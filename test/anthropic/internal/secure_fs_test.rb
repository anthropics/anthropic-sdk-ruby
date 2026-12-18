# frozen_string_literal: true

require "timeout"
require_relative "../test_helper"
require_relative "secure_fs/run_case"

class Anthropic::Test::SecureFSTest < Minitest::Test
  # The tests change the umask and the environment.
  extend Minitest::Serial
  include SecureFSRunCase

  TABLE = JSON.parse(File.read(File.join(__dir__, "secure_fs/cases.json"), encoding: "UTF-8"))
  # nil probes, which finds the anchored lookup.
  ANCHORING = nil
  NONE = {max_entries: nil, max_total_bytes: nil}.freeze
  TEMP_PREFIX = ".secure-fs-tmp-"
  # Every file system call that the module makes below a root is one of these methods.
  CALLS = [
    *[:open, :lstat, :stat, :readlink, :realpath, :rename, :unlink].map { File.method(_1).unbind },
    *[:mkdir, :rmdir, :children, :each_child].map { Dir.method(_1).unbind },
    *[:stat, :chmod, :fsync, :read, :each, :write].map { File.instance_method(_1) }
  ].freeze

  def setup
    # The tests need fifos, mode bits, /proc and names that are not UTF-8, and have only been run on Linux.
    skip("only on Linux") unless SFS::LINUX
    # The tests count open files, and the garbage collector can close ones that earlier tests left open.
    GC.disable
    # The modes the module sets must not depend on it.
    @umask = File.umask(0)
    LOOKUP.set_anchoring_for_tests(self.class::ANCHORING)
    @base = File.realpath(Dir.mktmpdir("secure-fs-"))
    @root = SFS::Root.at(trust(""), replaced_files: :keep_permissions)
  end

  def teardown
    GC.enable
    return unless @base

    dispose
    LOOKUP.set_anchoring_for_tests(nil)
    File.umask(@umask)
  end

  TABLE.fetch("cases").each do |the_case|
    define_method("test_#{the_case.fetch('name')}") do
      unmet = Process.euid.zero? ? ["not-root-user"] : []
      unmet += self.class::ANCHORING == false ? %w[anchored-lookup anchored-times] : %w[portable-lookup]
      the_case.fetch("requires", []).each { skip("needs #{_1}") if unmet.include?(_1) }

      # One broken open of a fifo blocks for ever.
      Timeout.timeout(60) { run_case(the_case, TABLE.fetch("fixtures")) }
    end
  end

  def test_a_config_file_that_the_root_user_owns_is_read
    stat = File.stat("/etc/hostname") if File.file?("/etc/hostname")
    fits = stat&.uid&.zero? && stat.mode.nobits?(0o022)
    skip("no /etc/hostname that only the root user can write") unless fits

    bytes = SFS.read_config_file(SFS::TrustedPath.trust("/etc/hostname"))

    assert_equal(File.binread("/etc/hostname"), bytes)
  end

  {"another user" => "insecure_permissions", "the root user" => "ok"}.each do |reader, expected|
    define_method("test_a config file that someone else owns, read by #{reader}: #{expected}") do
      owner = Process.euid
      skip("a file that the root user owns is fine for everyone") if owner.zero? && reader != "the root user"
      File.write("#{@base}/config", "", perm: 0o644)

      read = Process.stub(:euid, reader == "the root user" ? 0 : owner + 1) do
        outcome { SFS.read_config_file(trust("config")) }
      end

      assert_equal(expected, read)
    end
  end

  def test_a_not_found_that_the_block_of_read_stream_raises_does_not_mean_that_there_is_no_file
    File.write("#{@base}/a.txt", "A")
    raised = SFS::Error.new(:not_found, "elsewhere")

    error = assert_raises(SFS::Error) { @root.read_stream("a.txt") { raise raised } }

    assert_same(raised, error)
  end

  def test_what_path_for_subprocess_returns_is_no_trusted_path
    found = @root.path_for_subprocess("")

    assert_raises(ArgumentError) { SFS::Root.at(found, replaced_files: :owner_only) }
    assert_raises(ArgumentError) { SFS::Root.locate([trust(""), found], "a", replaced_files: :owner_only) }
    assert_raises(NoMethodError) { SFS::SubprocessPath.new("/etc") }
    assert_equal(@base, found.value)
  end

  # Nothing looks at the type of a name that was parsed from JSON. The list is ".." as bytes.
  [46, true, nil, [46, 46], {}].each do |name|
    define_method(
      "test_#{name.inspect} as a name or a path is a mistake in the program, and nothing is touched"
    ) do
      File.write("#{@base}/a.txt", "A")
      before = snapshot(@base)
      [
        -> { @root.ensure_root(name) },
        -> { @root.create_root(name) },
        -> { @root.write_tree(name, [], **NONE) },
        -> { @root.write_tree("no-string", [SFS::TreeDir.new(path: name)], **NONE) },
        -> { trust("").child(name) },
        -> { @root.read(name, max_bytes: 1000) },
        -> { @root.read_stream(name) { nil } },
        -> { @root.stat(name) },
        -> { @root.walk(name, if_unlistable: :skip, max_entries: nil, max_depth: nil) { nil } },
        -> { @root.write(name, "x", if_exists: :refuse) },
        -> { @root.remove(name) },
        -> { @root.remove_tree(name) },
        -> { @root.rename(name, "no-string") },
        -> { @root.rename("a.txt", name) },
        -> { @root.path_for_subprocess(name) },
        -> { SFS::Root.locate([trust("")], name, replaced_files: :owner_only) }
      ].each { |call| assert_raises(NoMethodError, &call) }

      assert_equal(before, snapshot(@base))
    end
  end

  def test_read_only_a_path_through_a_link_whose_target_is_not_valid_utf_8_refuses_every_change
    File.write("#{@base}/a.txt", "A")
    odd = "\xC3\x28".b
    File.symlink("./", "#{@base}/#{odd}")
    File.symlink(odd, "#{@base}/to-odd")
    guarded = @root.with_read_only([trust("to-odd")])

    outcomes = [
      outcome { guarded.write("unrelated", "X", if_exists: :replace) },
      outcome { guarded.ensure_root("unrelated") },
      outcome { guarded.read("a.txt", max_bytes: 1000) },
      outcome { guarded.read("to-odd/a.txt", max_bytes: 1000) },
      # A string holds any bytes here, so the link is followed.
      outcome { SFS.inside_any([trust("to-odd")]) }
    ]

    assert_equal(%w[read_only read_only ok invalid_path ok], outcomes)
    refute_path_exists("#{@base}/unrelated")
    assert(SFS.inside_any([trust("\xFFABC")]).call("#{@base}/\xFFabc/x"))
    assert_equal("\uFFFDabc", SFS.fold_name("\xFFABC".b, false))
    assert_match(/not valid UTF-8/, assert_raises(SFS::Error) { @root.stat("to-odd/a.txt") }.message)
  end

  def test_remove_tree_an_entry_that_someone_else_removes_first_is_no_failure_and_the_rest_goes
    Dir.mkdir("#{@base}/d")
    %w[f g].each { File.write("#{@base}/d/#{_1}", "") }
    remove = lambda do |op, arguments, _n|
      FileUtils.rm_f("#{@base}/d/f") if op == :lstat && arguments.first.end_with?("/f")
    end

    with_calls(remove) { @root.remove_tree("d") }

    refute_path_exists("#{@base}/d")
  end

  def test_the_temporary_file_of_a_replacing_write_is_owner_only_until_it_has_the_old_mode
    File.write("#{@base}/f", "x", perm: 0o664)
    seen = []
    look = lambda do |op, _arguments, _n|
      temp = Dir.children(@base).find { _1.start_with?(TEMP_PREFIX) }
      seen << "#{op} #{mode_of(File.lstat("#{@base}/#{temp}"))}" if [:chmod, :write].include?(op)
    end

    with_calls(look) { @root.write("f", "y", if_exists: :replace) }

    assert_equal(["chmod 600", "write 664"], seen)
    assert_equal("664", mode_of(File.lstat("#{@base}/f")))
  end

  [*%w[EINVAL ENOTSUP EOPNOTSUPP ENOSYS].map { ["fsync", _1] }, %w[chmod ENOTSUP]].each do |op, errno|
    define_method("test_a disk that has no #{op} and says #{errno} is written all the same") do
      File.write("#{@base}/a.txt", "A", perm: 0o644)

      with_calls(failing(op, errno)) { @root.write("a.txt", "new", if_exists: :replace) }

      assert_equal("new", File.read("#{@base}/a.txt"))
    end
  end

  [%w[fsync EIO], %w[write ENOSPC], %w[rename EIO]].each do |op, errno|
    define_method(
      "test_a replacing write whose #{op} fails with #{errno} leaves the old file and nothing else"
    ) do
      File.write("#{@base}/a.txt", "A")
      before = snapshot(@base)
      open = open_descriptors

      failed = outcome { with_calls(failing(op, errno)) { @root.write("a.txt", "new", if_exists: :replace) } }

      assert_equal("io #{errno}", failed)
      assert_equal([before, open], [snapshot(@base), open_descriptors])
    end
  end

  def test_the_check_for_proc_a_failure_that_says_nothing_about_proc_is_raised_and_not_remembered
    anchored_only("it sets the lookup itself, so one run is enough")
    open = open_descriptors

    failed = stat_while_proc_fails_with("EIO")

    assert_equal(["io EIO", open], [failed, open_descriptors])
    assert_equal(["anchored, asked", "anchored"], [next_lookup, next_lookup])
  end

  # No /proc is mounted, or a sandbox denies it: Landlock and AppArmor say EACCES, a seccomp filter EPERM.
  %w[ENOENT EACCES EPERM].each do |errno|
    define_method(
      "test_without a /proc that it may read (#{errno}) the portable lookup is taken, " \
      "and /proc is not asked again"
    ) do
      anchored_only("it sets the lookup itself, so one run is enough")

      done = stat_while_proc_fails_with(errno)

      assert_equal(%w[ok portable], [done, next_lookup])
    end
  end

  from_outside = ->(size) { "OUTSIDE" if size == "OUTSIDE".size }
  listed = lambda do |root, if_unlistable|
    seen = []
    root.walk("d", if_unlistable: if_unlistable, max_entries: nil, max_depth: nil) do |entry|
      seen.push(entry.path, (from_outside.call(entry.size) if entry.kind == :file))
    end
    seen
  end
  tree = [
    SFS::TreeFile.new(path: "a/b", executable: true, content: "DATA"),
    SFS::TreeFile.new(path: "c", executable: false, content: "DATA")
  ]
  # The entry of root/d that a link takes the place of, and the call.
  OPS = {
    "read" => ["f", ->(root) { root.read("d/f", max_bytes: 1000) }],
    "read_stream" => ["f", ->(root) { root.read_stream("d/f") { |_size, chunks| chunks.to_a.join } }],
    "stat" => ["f", ->(root) { from_outside.call(root.stat("d/f")&.size) }],
    "walk, skip" => ["t", ->(root) { listed.call(root, :skip) }],
    "walk, refuse" => ["t", ->(root) { listed.call(root, :refuse) }],
    "write, refuse" => ["w", ->(root) { root.write("d/w", "DATA", if_exists: :refuse) }],
    "write, replace" => ["g", ->(root) { root.write("d/g", "DATA", if_exists: :replace) }],
    "remove" => ["h", ->(root) { root.remove("d/h") }],
    "remove_tree" => ["t", ->(root) { root.remove_tree("d/t") }],
    "rename, from" => ["m", ->(root) { root.rename("d/m", "got") }],
    "rename, to" => ["n", ->(root) { root.rename("top", "d/n") }],
    "create_root" => ["c", ->(root) { root.ensure_root("d").create_root("c") }],
    "ensure_root" => ["e", ->(root) { root.ensure_root("d").ensure_root("e").ensure_root("e") }],
    "write_tree" => ["i", ->(root) { root.ensure_root("d").write_tree("i", tree, **NONE) }],
    "destroy" => ["o", ->(root) { root.ensure_root("d").create_root("o").destroy }],
    "path_for_subprocess" => ["f", ->(root) { root.path_for_subprocess("d/f") && nil }]
  }.freeze

  ["the parent", "the entry", "the temporary name"].product(OPS.to_a).each do |swapped, (name, (entry, run))|
    next if swapped == "the temporary name" && !["write, replace", "write_tree"].include?(name)

    define_method(
      "test_a link that leaves, put there right before any one OS call, in place of #{swapped}: #{name}"
    ) do
      anchored_only("the portable lookup holds nothing in place, so there a swapped directory wins")
      fill("#{@base}/outside", "OUTSIDE")
      File.write("#{@base}/outside/only-outside", "")
      open = open_descriptors

      wins = calls_at_which_a_link_wins(swapped, entry, run)

      assert_empty(wins)
      assert_equal(open, open_descriptors)
    end
  end

  def test_a_file_put_in_place_of_the_top_right_before_it_is_opened_is_not_taken_for_a_directory
    anchored_only("the portable lookup opens no directory")
    Dir.mkdir("#{@base}/top")
    root = SFS::Root.at(trust("top"), replaced_files: :owner_only)
    swap = lambda do |op, arguments, _n|
      next unless op == :open && arguments.first == "#{@base}/top"

      Dir.rmdir("#{@base}/top")
      File.write("#{@base}/top", "")
    end

    read = outcome { with_calls(swap) { root.read("a", max_bytes: 1000) } }

    assert_equal("not_a_directory", read)
  end

  def test_from_env_takes_a_value_that_is_not_valid_utf_8_as_it_is
    ENV["SECURE_FS_CASES"] = "/tmp/\xFF"

    found = SFS::TrustedPath.from_env("SECURE_FS_CASES")

    assert_equal("/tmp/\xFF".b, found.value.b)
  ensure
    ENV.delete("SECURE_FS_CASES")
  end

  private

  def anchored_only(why) = (skip(why) if self.class::ANCHORING == false)

  def trust(relative) = SFS::TrustedPath.trust(Pathname.new("#{@base}/#{relative}"))

  # "ok", or the code of the refusal, with its errno if it has one.
  def outcome
    yield
    "ok"
  rescue SFS::Error => e
    [e.code, e.errno].compact.join(" ")
  end

  # before runs right before each file system call of the module but the reads of a listing, with the method, its
  # arguments and the number of the call. It can change the disk, or raise what the call is to fail with.
  def with_calls(before)
    n = 0
    in_the_module = true
    CALLS.each do |real|
      hooked = lambda do |*arguments, **options, &block|
        if in_the_module
          # What a test does to the disk is no call of the module.
          in_the_module = false
          begin
            before.call(real.name, arguments, n += 1)
          ensure
            in_the_module = true
          end
        end
        real.bind_call(self, *arguments, **options, &block)
      end
      replace(real, hooked)
    end
    yield
  ensure
    CALLS.each { replace(_1, _1) }
  end

  # Removed first, or ruby -w warns that the method is defined again.
  def replace(real, body)
    real.owner.remove_method(real.name)
    real.owner.define_method(real.name, body)
  end

  # The first call of op fails with errno.
  def failing(op, errno, at: ->(_arguments) { true })
    done = false
    lambda do |name, arguments, _n|
      next if name != op.to_sym || done || !at.call(arguments)

      done = true
      raise Errno.const_get(errno)
    end
  end

  def via_proc = ->(arguments) { arguments.first.to_s.start_with?("/proc/self/fd") }

  def stat_while_proc_fails_with(errno)
    outcome { with_calls(failing("stat", errno, at: via_proc)) { @root.stat("") } }
  end

  # Which lookup the next call takes, and whether it asks /proc again.
  def next_lookup
    via = asked = false
    look = lambda do |op, arguments, _n|
      via = true if op == :lstat && via_proc.call(arguments)
      asked = true if op == :stat && via_proc.call(arguments)
    end
    with_calls(look) { @root.stat("") }
    "#{via ? 'anchored' : 'portable'}#{', asked' if asked}"
  end

  def fill(dir, tag)
    FileUtils.mkdir_p("#{dir}/t/u")
    %w[f g h m t/u/x].each { File.write("#{dir}/#{_1}", tag) }
  end

  def put_link(swapped, entry)
    parent = "#{@base}/root/d"
    if swapped == "the parent"
      File.rename(parent, "#{parent}.was")
      return File.symlink("../outside", parent)
    end
    temps = Dir.children(parent).select { _1.start_with?(TEMP_PREFIX) }
    (swapped == "the entry" ? [entry] : temps).each do |name|
      # A directory for a directory: through a link to a file, a module that follows it would only fail.
      alike = File.directory?("#{parent}/#{name}") ? "t" : "f"
      FileUtils.rm_rf("#{parent}/#{name}")
      File.symlink("../../outside/#{alike}", "#{parent}/#{name}")
    end
  end

  # Makes the call once per file system call that it makes, with the link put there right before that one.
  def calls_at_which_a_link_wins(swapped, entry, run)
    inside = "#{@base}/root"
    root = SFS::Root.at(trust("root"), replaced_files: :keep_permissions)
    before = snapshot("#{@base}/outside")
    renew = lambda do
      FileUtils.rm_rf(inside)
      fill("#{inside}/d", "inside")
      # A mode that a replacing write has to set, and that nothing outside has.
      File.chmod(0o640, "#{inside}/d/g")
      File.write("#{inside}/top", "in")
    end
    renew.call
    calls = 0
    with_calls(->(_op, _arguments, n) { calls = n }) { run.call(root) }
    (1..calls).select do |k|
      renew.call
      swap = ->(_op, _arguments, n) { put_link(swapped, entry) if n == k }
      value = begin
        with_calls(swap) { run.call(root) }
      rescue SFS::Error
        nil
      end
      temp_left = snapshot(inside).join.include?(TEMP_PREFIX)
      snapshot("#{@base}/outside") != before || temp_left || value.to_s.match?(/OUTSIDE|only-outside/)
    end
  end
end

class Anthropic::Test::SecureFSPortableLookupTest < Anthropic::Test::SecureFSTest
  ANCHORING = false
end
