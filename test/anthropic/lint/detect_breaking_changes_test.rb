# frozen_string_literal: true

require "open3"
require "rbs"
require "tmpdir"

require_relative "../../../scripts/detect-breaking-changes"
require_relative "../test_helper"

class Anthropic::Test::DetectBreakingChangesTest < Minitest::Test
  ROOT = DetectBreakingChanges::ROOT

  CARD = <<~RBS.freeze
    module #{ROOT}
      class Card
        attr_accessor id: String

        attr_reader limit: Integer

        def charge: (Integer amount, ?Hash[Symbol, untyped] opts) -> Card

        def list: (owner: String | Symbol, ?limit: Integer) -> Array[Card]

        def each: () { (Card) -> void } -> void

        def initialize: (id: String) -> void

        def self.find: () -> Card

        private def secret: () -> void
      end

      module Kind
        type kind = :visa | :amex

        VISA: :visa
        AMEX: :amex
      end
    end
  RBS

  # CI can set `GIT_DIR`, which would point git at another repository
  NO_GIT = ENV.keys.grep(/\AGIT_/).to_h { [_1, nil] }.freeze

  # what to replace in CARD, with what, and what is listed then
  CHANGES = [
    ["def charge", "private def charge", "Method #{ROOT}::Card#charge"],
    ["attr_accessor id", "attr_reader id", "Method #{ROOT}::Card#id="],
    ["    def self.find: () -> Card\n", "", "Method #{ROOT}::Card.find"],
    ["    AMEX: :amex\n", "", "Constant #{ROOT}::Kind::AMEX"],
    [/  class Card.*?^  end\n/m, "", "Class #{ROOT}::Card"],
    ["?limit:", "limit:", "Changed #{ROOT}::Card#list now needs limit"],
    ["?limit:", "page: Integer, ?limit:", "Changed #{ROOT}::Card#list now needs page"],
    [", ?limit: Integer", "", "Changed #{ROOT}::Card#list no longer takes limit"],
    [
      "String | Symbol",
      "Symbol",
      "Changed #{ROOT}::Card#list takes owner as ::Symbol, not ::String | ::Symbol"
    ],
    ["amount, ", "amount, String unit, ", "Changed #{ROOT}::Card#charge takes other positional arguments"],
    ["(id: String)", "(id: String, unit: String)", "Changed #{ROOT}::Card.new now needs unit"],
    [" { (Card) -> void }", "", "Changed #{ROOT}::Card#each no longer takes a block"],
    ["{ (Card)", "{ (String)", "Changed #{ROOT}::Card#each passes its block ::String, not ::#{ROOT}::Card"],
    ["VISA: :visa", "VISA: :card", "Changed #{ROOT}::Kind::VISA is :card, not :visa"],
    ["limit: Integer\n", "limit: String\n", "Changed #{ROOT}::Card#limit returns ::String, not ::Integer"]
  ].freeze

  # replacements in CARD that fit its old callers
  KEPT = [
    ["?limit: Integer", "?limit: Float?, ?page: Integer"],
    ["String | Symbol", "String | Symbol | Card"],
    ["limit: Integer\n", "limit: Integer?\n"],
    ["?Hash[Symbol, untyped] opts", "?untyped opts"],
    ["    private def secret: () -> void\n", ""]
  ].freeze

  def test_lists_what_no_longer_fits_the_old_callers
    CHANGES.each do |pattern, replacement, expected|
      assert_equal([expected], changes(CARD, CARD.sub(pattern, replacement)))
    end
  end

  def test_passes_what_fits_the_old_callers
    assert_empty(changes(CARD, CARD))
    KEPT.each do |pattern, replacement|
      refute_equal(CARD, CARD.sub(pattern, replacement))
      assert_empty(changes(CARD, CARD.sub(pattern, replacement)))
    end
  end

  def test_how_a_model_is_built_counts_if_a_caller_sends_it
    old = <<~RBS
      module #{ROOT}
        module Internal
          module Type
            class BaseModel
            end
          end
        end

        class Card < Internal::Type::BaseModel
          attr_accessor limit: Integer?

          def initialize: (limit: Integer?) -> void
        end

        module Resources
          class Cards
            def create: (card: Integer) -> Card
          end
        end
      end
    RBS
    new = old.gsub("Integer?", "Integer").sub("limit: Integer)", "limit: Integer, brand: String)")

    assert_empty(changes(old, new))

    sent = ->(text) { text.sub("card: Integer", "card: Card") }

    assert_equal(
      [
        "Changed #{ROOT}::Card#limit= takes limit as ::Integer, not ::Integer?",
        "Changed #{ROOT}::Card.new now needs brand"
      ],
      changes(sent.call(old), sent.call(new))
    )
  end

  def test_a_name_that_moved_behind_an_alias_is_kept
    moved = CARD.sub("module #{ROOT}\n", "module #{ROOT}\n  class Card = Models::Card\n\n  module Models\n")
                .sub("  module Kind\n", "  end\n\n  module Kind\n")

    assert_empty(changes(CARD, moved))
    assert_equal(["Method #{ROOT}::Card#id="], changes(CARD, moved.sub("attr_accessor id", "attr_reader id")))
  end

  def test_internal_names_count_only_through_a_public_class
    old = <<~RBS
      module #{ROOT}
        module Internal
          class Base
            def to_h: () -> Hash[Symbol, untyped]
          end

          class Page
          end
        end

        class Card < Internal::Base
        end
      end
    RBS

    assert_empty(changes(old, old.gsub("Base", "Model").sub("Page", "Cursor")))
    assert_equal(["Method #{ROOT}::Internal::Base#to_h"], changes(old, old.sub(/^ *def to_h.*\n/, "")))
  end

  def test_lists_a_lost_superclass_and_what_it_gave
    old = <<~RBS
      module #{ROOT}
        class Error
          def status: () -> Integer
        end

        class RateLimitError < Error
        end
      end
    RBS
    expected = [
      "Ancestor #{ROOT}::RateLimitError no longer inherits from or includes #{ROOT}::Error",
      "Method #{ROOT}::RateLimitError#status"
    ]

    assert_equal(expected, changes(old, old.sub(" < Error", "")))
  end

  def test_the_script_compares_with_a_commit
    Dir.mktmpdir do |repo|
      FileUtils.mkdir_p("#{repo}/scripts")
      FileUtils.cp(
        File.expand_path("../../../scripts/detect-breaking-changes.rb", __dir__),
        "#{repo}/scripts"
      )
      write(repo, CARD)
      identity = %w[-c user.name=test -c user.email=test@example.com -c commit.gpgsign=false]
      git = ["git", "-C", repo, *identity]
      [%w[init --quiet], %w[add .], %w[commit --quiet --message old]].each do |arguments|
        system(NO_GIT, *git, *arguments, exception: true)
      end

      assert_equal(0, run_script(repo).last)

      write(repo, CARD.sub("    AMEX: :amex\n", ""))
      output, status = run_script(repo)

      assert_equal(1, status)
      assert_includes(output, "Constant  #{ROOT}::Kind::AMEX")
    end
  end

  private

  def run_script(repo)
    output, status = Open3.capture2e(
      NO_GIT,
      RbConfig.ruby,
      "scripts/detect-breaking-changes.rb",
      "HEAD",
      chdir: repo
    )
    [output, status.exitstatus]
  end

  def changes(old, new)
    signatures = [old, new].map do |text|
      Dir.mktmpdir do |dir|
        write(dir, text)
        DetectBreakingChanges::Signatures.new(dir)
      end
    end
    DetectBreakingChanges.changes(*signatures).map { _1.join(" ") }
  end

  def write(root, text)
    FileUtils.mkdir_p("#{root}/sig")
    File.write("#{root}/sig/all.rbs", text)
    File.write("#{root}/manifest.yaml", "dependencies: []\n")
  end
end
