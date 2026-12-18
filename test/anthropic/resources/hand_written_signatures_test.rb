# frozen_string_literal: true

require_relative "../test_helper"

class Anthropic::Test::Resources::HandWrittenSignaturesTest < Minitest::Test
  ROOT = File.expand_path("../../..", __dir__)

  # tripwire: copy the change in the type of #create's `messages` to the runner's doc comments
  def test_runner_yard_message_types_match_create
    path = "lib/anthropic/helpers/tools/runner.rb"
    runner = File.read("#{ROOT}/#{path}")
    create = File.read("#{ROOT}/lib/anthropic/resources/beta/messages.rb")
    expected = yard_params(create, "create").last.to_h.fetch("messages")
    {
      "#feed_messages" => /# @param messages \[(.*)\]\n *def feed_messages\(/,
      "#current_messages" => /# @return \[(.*)\]\n *private def current_messages /
    }.each do |name, pattern|
      assert_equal(expected, capture(runner, pattern).first, "#{path}, #{name}")
    end
  end

  private

  # The `@overload` argument list, then each `@param`'s name and types. Descriptions are left out.
  def yard_params(source, name)
    overload, params = capture(source, /^ *# @overload #{name}\((.*?)\)\n(.*?)^ *# @return/m)
    [overload, params.scan(/@param (\w+) \[(.*?)\](?: |$)/)]
  end

  def capture(source, pattern)
    source.match(pattern)&.captures || flunk("nothing matches #{pattern.inspect}")
  end
end
