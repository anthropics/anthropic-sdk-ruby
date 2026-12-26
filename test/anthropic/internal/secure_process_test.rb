# frozen_string_literal: true

require_relative "../test_helper"
require_relative "secure_process/run_case"

class Anthropic::Test::SecureProcessTest < Minitest::Test
  # The cases change the environment.
  extend Minitest::Serial

  S = Anthropic::Internal::SecureProcess
  SecureFS = Anthropic::Internal::SecureFS
  TABLE = JSON.parse(File.read(File.join(__dir__, "secure_process/cases.json"), encoding: "UTF-8"))
  ANYWHERE = S::Programs.not_inside([])
  NONE = S.args("")
  HOST = S::Env::HostWithout.new(names: [])
  LONG = SecureProcessCase::LONG

  # One for all the cases, made at the first one.
  def self.runner
    @runner ||= SecureProcessCase.new(TABLE.fetch("tree")).tap { |made| Minitest.after_run { made.close } }
  end

  def setup
    skip("The tests read /proc and have only been run on Linux.") unless SecureFS::LINUX
    @base = File.realpath(Dir.mktmpdir("secure-process-"))
    @basic = {cwd: trust(@base), timeout: LONG, max_bytes: 1000, exits: {0 => :ok}}
    @host = ENV.to_h
    @sessions = []
  end

  def teardown
    @sessions&.each(&:close)
    ENV.replace(@host) if @host
    FileUtils.rm_rf(@base) if @base
  end

  def trust(path) = SecureFS::TrustedPath.trust(path)

  def plant(file, body)
    FileUtils.mkdir_p(File.dirname("#{@base}/#{file}"))
    File.write("#{@base}/#{file}", "#!/bin/sh\n#{body}\n", perm: 0o755)
    "#{@base}/#{file}"
  end

  # The tests build their programs, so these paths are no literals, and are frozen here.
  def script(body) = ANYWHERE.at(plant("bin/script", body).freeze)

  # Closed when the test is over, however it ends.
  def session_of(program, env: S::Env::Exactly.new(vars: {}), cwd: @base)
    S::Session.start(program, NONE, env: env, cwd: trust(cwd)).tap { @sessions << _1 }
  end

  def shell(**) = session_of(ANYWHERE.at("/bin/sh"), **)

  def needs(name) = ANYWHERE.find(name) || skip("no #{name} on the PATH")

  # The input has END where the exchange ends.
  def ask(session, input, timeout: LONG)
    session.exchange(max_bytes: 100, timeout: timeout) do |marker|
      "#{input.sub('END', "echo #{marker} $?; echo #{marker} >&2")}\n"
    end
  end

  def refused(code, &call)
    error = assert_raises(S::Error, &call)
    assert_equal(code, error.code)
    error
  end

  def running?(pid)
    stat = File.binread("/proc/#{pid}/stat")
    !%w[Z X].include?(stat[stat.rindex(")") + 2])
  rescue SystemCallError
    false
  end

  def now = Process.clock_gettime(Process::CLOCK_MONOTONIC)

  def wait_until(what)
    deadline = now + LONG
    until yield
      flunk("never happened: #{what}") if now > deadline
      sleep(0.01)
    end
    pass
  end

  # The pid that the file in base holds, once it holds one.
  def written(file)
    wait_until("a pid in #{file}") { File.size?("#{@base}/#{file}") }
    File.read("#{@base}/#{file}").to_i
  end

  # What the module sends while the block runs.
  def signals(&)
    kill = Process.method(:kill)
    sent = []
    Process.stub(:kill, ->(*signal) { sent.push(signal) && kill.call(*signal) }, &)
    sent
  end

  def assert_gone(*pids) = pids.each { |pid| wait_until("#{pid} is gone") { !running?(pid) } }

  # What the code prints in a Ruby of its own that has loaded the module.
  def ruby(code)
    File.write("#{@base}/program.rb", <<~RUBY + code)
      # frozen_string_literal: true
      require #{S.method(:run).source_location.first.inspect}
      S = #{S.name}
      SH = S::Programs.not_inside([]).at("/bin/sh")
      ROOT = #{SecureFS.name}::TrustedPath.trust("/")
    RUBY
    command = [RbConfig.ruby, "--disable-gems", "#{@base}/program.rb"]
    IO.popen({"RUBYOPT" => nil}, command, err: [:child, :out], &:read)
  end

  # This port meets every word of requires.
  %w[args env programs clean marker].each do |area|
    TABLE.fetch(area).each do |the_case|
      define_method("test_#{area}: #{the_case.fetch('name')}") do
        got, want = self.class.runner.run(area, the_case)

        assert_equal(want, got)
      end
    end
  end

  def test_what_path_for_subprocess_returns_is_a_working_directory_or_an_argument
    plant("work/tool", "true")
    root = SecureFS::Root.at(trust(@base), replaced_files: :owner_only)
    work = root.path_for_subprocess("work")
    tool = root.path_for_subprocess("work/tool")

    result = S.run(script('pwd; echo "$1"'), S.args("{}", tool), **@basic, cwd: work)

    assert_equal(S::RunResult.new(:ok, "#{@base}/work\n#{@base}/work/tool\n"), result)
  end

  def test_an_expected_exit_code_comes_back_as_the_callers_word_and_any_other_raises_with_a_terminal_safe_stderr
    program = script('printf "\033[31mproblem\n" >&2; exit "$1"')
    exits = {0 => :found, 1 => :nothing}

    result = S.run(program, S.args("1"), **@basic, exits: exits)
    error = refused(:unexpected_exit) { S.run(program, S.args("3"), **@basic, exits: exits) }

    assert_equal(S::RunResult.new(:nothing, ""), result)
    assert_equal("script ended with an exit code that is not expected (3)", error.message)
    assert_equal([3, "problem\n"], [error.exit_code, error.stderr])
  end

  def test_the_end_by_a_signal_is_not_an_exit_code
    error = refused(:killed) { S.run(script("kill -KILL $$"), NONE, **@basic) }

    assert_nil(error.exit_code)
    assert_includes(error.message, "(SIGKILL)")
  end

  def test_a_lost_exit_status_is_killed_and_not_a_success
    handler = trap("CLD", "IGNORE")

    error = refused(:killed) { S.run(script("exit 1"), NONE, **@basic, exits: {0 => :found, 1 => :nothing}) }

    assert_operator(error.message, :end_with?, "(unknown)")
  ensure
    trap("CLD", handler)
  end

  def test_a_child_process_that_run_starts_reads_nothing_from_stdin
    result = S.run(ANYWHERE.at("/bin/cat"), NONE, **@basic)

    assert_equal(S::RunResult.new(:ok, ""), result)
  end

  def test_at_the_time_limit_the_child_and_its_children_are_gone_and_the_error_has_what_was_read_terminal_safe
    program = script('/bin/sleep 60 & printf "\033[31m$!\n"; wait')

    error = refused(:timed_out) { S.run(program, NONE, **@basic, timeout: 5) }

    assert_match(/\A\d+\n\z/, error.output)
    assert_gone(error.output.to_i)
  end

  def test_at_the_cap_the_child_is_stopped_and_the_result_has_a_head_and_no_stdout
    program = script("echo $$ > pid; while :; do echo 123456789; done")

    cut = S.run(program, NONE, **@basic, max_bytes: 15)

    assert_equal(S::Truncated.new("123456789\n12345"), cut)
    refute_respond_to(cut, :stdout)
    refute(running?(written("pid")))
  end

  def test_after_the_exit_of_the_child_its_output_is_read_to_the_end_of_the_pipes_for_at_most_2_s_and_never_past_the_time_limit
    needs("setsid")
    wait = 'while kill -0 "$1" 2> /dev/null; do /bin/sleep 0.01; done'
    holder = %(setsid /bin/sh -c 'echo $$ > "$0"; #{wait}; echo late; exec /bin/sleep 30' "$1" $$)
    program = script(%(#{holder} & until [ -s "$1" ]; do /bin/sleep 0.01; done; echo bye))

    result = S.run(program, S.args("one"), **@basic)
    start = now
    refused(:timed_out) { S.run(program, S.args("two"), **@basic, timeout: 1) }
    took = now - start
    # On a slow machine the second background process can be gone already, or its file missing.
    S.run(script("kill -KILL $(cat one two); true"), NONE, **@basic)

    assert_equal(S::RunResult.new(:ok, "bye\nlate\n"), result)
    assert_operator(took, :<, 2)
  end

  def test_an_error_that_another_thread_raises_into_a_run_stops_the_child
    program = script("echo $$ > pid; exec /bin/sleep 60")
    call = Thread.new { S.run(program, NONE, **@basic) }
    call.report_on_exception = false
    pid = written("pid")

    call.raise(Interrupt)

    assert_raises(Interrupt) { call.value }
    refute(running?(pid))
  end

  def test_an_error_that_another_thread_raises_into_the_start_of_a_session_stops_the_child
    cwd = trust(@base)
    # Like one from another thread, it waits until the pid is on record.
    def cwd.value = Thread.current.raise(Interrupt) || super

    start = -> { S::Session.start(ANYWHERE.at("/bin/sh"), NONE, env: HOST, cwd: cwd) }

    sent = signals { assert_raises(Interrupt, &start) }

    refute(running?(sent.fetch(0).last.abs))
  end

  def test_a_working_directory_that_only_has_a_reader_named_value_is_refused
    refused(:invalid_argument) { S.run(script("true"), NONE, **@basic, cwd: Struct.new(:value).new(@base)) }
  end

  def test_a_missing_working_directory_is_told_apart_from_a_missing_program
    program = script("true")

    no_directory = refused(:cannot_start) { S.run(program, NONE, **@basic, cwd: trust("#{@base}/missing")) }
    File.delete("#{@base}/bin/script")
    no_program = refused(:cannot_start) { S.run(program, NONE, **@basic) }

    assert_includes(no_directory.message, "the working directory is missing")
    refute_includes(no_program.message, "the working directory is missing")
    assert_nil(no_program.cause)
  end

  def test_a_session_answers_calls_one_at_a_time
    session = shell
    say = ->(word) { Thread.new { ask(session, "echo #{word}; echo not #{word} >&2; END") } }

    answers = [say.call("one"), say.call("two")].map(&:value)

    assert_equal(%w[one two].map { S::Exchange.new("#{_1}\n", "not #{_1}\n", " 0") }, answers)
  end

  def test_a_time_limit_closes_the_session_and_stops_what_the_shell_started_also_outside_its_group
    needs("setsid")
    session = shell(env: HOST)
    input = %q(setsid /bin/sh -c 'setsid /bin/sleep 60 & printf "\033[31m$!\n"; wait' & wait)

    error = refused(:timed_out) { ask(session, input, timeout: 5) }

    assert_match(/\A\d+\n\z/, error.output)
    refute(running?(error.output.to_i))
    assert_predicate(session, :closed?)
    refused(:closed) { ask(session, "") }
  end

  def test_a_shell_that_ends_in_the_middle_of_an_exchange_is_an_error_with_what_it_said
    session = shell

    input = 'printf "a\033[31mb\n"; printf "c\033[31md\n" >&2; exit 3'
    error = refused(:unexpected_exit) { ask(session, input) }
    killed = refused(:killed) { ask(shell, "echo out; kill -KILL $$") }

    assert_equal([3, "ab\n", "cd\n"], [error.exit_code, error.output, error.stderr])
    assert_predicate(session, :closed?)
    assert_equal([nil, "out\n"], [killed.exit_code, killed.output])
    assert_includes(killed.message, "(SIGKILL)")
  end

  def test_a_close_in_the_middle_of_an_exchange_is_an_error_of_its_own
    session = shell
    call = Thread.new { refused(:closed) { ask(session, "echo > started; /bin/sleep 60") } }
    wait_until("the exchange") { File.exist?("#{@base}/started") }

    session.close

    assert_nil(call.value.exit_code)
  end

  def test_input_for_a_child_that_never_reads_does_not_outlast_the_time_limit
    session = session_of(script("exec /bin/sleep 60"))

    refused(:timed_out) { session.exchange(max_bytes: 10, timeout: 1) { "x" * (4 << 20) } }
  end

  def test_a_session_that_cannot_start_says_so_at_the_start
    error = refused(:cannot_start) { shell(cwd: "#{@base}/missing") }

    assert_equal("sh could not be started (ENOENT): the working directory is missing", error.message)
  end

  def test_an_empty_or_relative_path_entry_is_not_searched_although_the_working_directory_has_the_program
    plant("tool", "true")
    ENV["PATH"] = ":.:"

    found = Dir.chdir(@base) { ANYWHERE.find("tool") }

    assert_nil(found)
  end

  [5, Float::NAN, true, nil, {}].each do |value|
    define_method("test_args_refuses_#{value.inspect}_in_the_place_of_a_string") do
      refused(:invalid_argument) { S.args("{}", value) }
      refused(:invalid_argument) { S.args("--option={}", value) }
    end
  end

  def test_a_template_has_as_many_places_as_values
    refused(:invalid_argument) { S.args("x {}") }
    refused(:invalid_argument) { S.args("x {}", "a", "b") }
  end

  def test_only_the_module_makes_its_objects_and_it_takes_only_literals
    [S::Program, S::Programs, S::Args, S::Session].each { |type| assert_raises(NoMethodError) { type.new } }
    word = "id"

    refused(:invalid_argument) { S.args("-c #{word}") }
    refused(:invalid_argument) { ANYWHERE.find("#{word}x") }
    refused(:invalid_argument) { ANYWHERE.at("/bin/#{word}") }
    refused(:invalid_argument) { ANYWHERE.at(trust("/bin/sh")) }
  end

  def test_timeout_and_max_bytes_are_checked_before_anything_starts
    program = script("echo > started")
    session = shell
    input = ->(_marker) { flunk("the input was asked for") }

    [0, -1, 0.0005, Float::NAN, 2_147_483.648, "10", nil].each do |timeout|
      refused(:invalid_argument) { S.run(program, NONE, **@basic, timeout: timeout) }
      refused(:invalid_argument) { session.exchange(max_bytes: 100, timeout: timeout, &input) }
    end
    [-1, 2.5, Float::NAN, 2**53, "10", nil].each do |max_bytes|
      refused(:invalid_argument) { S.run(program, NONE, **@basic, max_bytes: max_bytes) }
      refused(:invalid_argument) { session.exchange(max_bytes: max_bytes, timeout: LONG, &input) }
    end

    refute_path_exists("#{@base}/started")
  end

  def test_on_windows_every_start_is_refused
    program = script("true")
    S.__send__(:remove_const, :WINDOWS)
    S.const_set(:WINDOWS, true)

    calls = [-> { S.run(program, NONE, **@basic) }, -> { session_of(program) }]

    errors = calls.map { refused(:cannot_start, &_1) }

    assert_equal(["script could not be started: Windows is not supported"] * 2, errors.map(&:message))
  ensure
    S.__send__(:remove_const, :WINDOWS)
    S.const_set(:WINDOWS, false)
  end

  def test_an_error_that_another_thread_raises_into_an_exchange_closes_the_session
    session = shell
    call = Thread.new { ask(session, "echo $$ > pid; /bin/sleep 60") }
    call.report_on_exception = false
    pid = written("pid")

    call.raise(Interrupt)

    assert_raises(Interrupt) { call.value }
    assert_predicate(session, :closed?)
    refute(running?(pid))
  end

  def test_a_stop_sends_nothing_but_sigkill_to_the_group_and_to_each_process_by_its_own_number
    session = shell
    answer = ask(session, "/bin/sh -c 'echo $PPID $$; END; exec /bin/sleep 60' &")
    leader, job = answer.stdout.split.map(&:to_i)

    sent = signals { session.close }

    assert_empty([[:KILL, -leader], [:KILL, job]] - sent)
    assert_equal([:KILL], sent.map(&:first).uniq - [0])
  end

  def test_a_stop_finds_a_process_in_the_session_of_the_child_that_has_left_the_group_and_lost_its_parent
    needs("timeout")
    session = shell(env: HOST)
    # timeout makes a group of its own, and the shell in brackets is gone at once.
    ask(session, '(timeout 60 /bin/sh -c "echo \$\$ > pid; exec /bin/sleep 60" &); END')
    pid = written("pid")

    session.close

    refute(running?(pid))
  end

  def test_a_stop_finds_what_starts_while_it_lists_the_processes
    needs("timeout")
    session = shell(env: HOST)
    ask(
      session,
      'timeout 60 /bin/sh -c "echo > late; echo > ready; while :; do (sleep 0.3; echo >> late) & /bin/true; done" & END'
    )
    written("ready")

    session.close

    before = File.size("#{@base}/late")
    sleep(0.6)
    assert_equal(before, File.size("#{@base}/late"))
  end

  def test_a_proc_of_another_pid_namespace_is_not_used_so_nobody_outside_the_group_gets_a_signal
    needs("setsid")
    session = shell(env: HOST)
    ask(session, 'setsid /bin/sh -c "echo \$\$ > pid; exec /bin/sleep 60" & END')
    pid = written("pid")

    File.stub(:readlink, "1") { session.close }

    assert(running?(pid))
  ensure
    Process.kill(:KILL, pid) if pid && running?(pid)
  end

  def test_a_process_whose_stat_file_reads_as_empty_counts_as_gone
    session = shell

    File.stub(:binread, "") { session.close }

    assert_predicate(session, :closed?)
  end

  def test_when_the_host_process_exits_the_children_and_what_they_started_are_stopped_also_outside_the_group
    needs("setsid")
    said = ruby(<<~'RUBY')
      shell = S::Session.start(SH, S.args(""), env: S::Env::HostWithout.new(names: []), cwd: ROOT)
      input = 'echo $$; setsid /bin/sh -c "echo \$\$; echo MARK; echo MARK >&2; exec /bin/sleep 60" &'
      puts shell.exchange(max_bytes: 100, timeout: 20) { "#{input.gsub('MARK', _1)}\n" }.stdout
    RUBY

    assert_equal(2, said.split.size, said)
    assert_gone(*said.split.map(&:to_i))
  end

  def test_when_a_signal_kills_the_host_process_the_child_is_stopped
    said = ruby(<<~'RUBY')
      shell = S::Session.start(SH, S.args(""), env: S::Env::HostWithout.new(names: []), cwd: ROOT)
      $stdout.sync = true
      puts shell.exchange(max_bytes: 100, timeout: 20) { "/bin/sleep 60 & echo $!; echo #{_1}; echo #{_1} >&2\n" }.stdout
      Process.kill(:KILL, Process.pid)
    RUBY

    assert_gone(Integer(said))
  end

  def test_when_the_host_process_exits_a_child_process_whose_start_is_in_progress_is_stopped
    said = ruby(<<~RUBY)
      S.const_get(:Child).prepend(Module.new { private def spawn(...) = super.tap { sleep(0.3) } })
      argv = S.args("-c {}", "echo $$ > #{@base}/pid; exec /bin/sleep 60")
      # The call can see its child killed before the process is gone.
      Thread.report_on_exception = false
      Thread.new { S.run(SH, argv, cwd: ROOT, timeout: 60, max_bytes: 0, exits: {}) }
      sleep(0.001) until File.size?("#{@base}/pid")
    RUBY

    assert_empty(said)
    assert_gone(written("pid"))
  end

  def test_when_another_thread_has_closed_the_watchdog_the_host_process_exits_without_an_error
    said = ruby(<<~RUBY)
      S.const_get(:Child).prepend(Module.new { def sweep(table) = [@watchdog.close, super].last })
      S::Session.start(SH, S.args(""), env: S::Env::HostWithout.new(names: []), cwd: ROOT)
    RUBY

    assert_empty(said)
  end

  def test_the_host_process_can_exit_while_another_thread_stops_a_child
    said = ruby(<<~RUBY)
      S.const_get(:Child).prepend(Module.new { private def left? = sleep(0.3) && super })
      argv = S.args("-c {}", "exec /bin/sleep 60")
      Thread.report_on_exception = false
      Thread.new { S.run(SH, argv, cwd: ROOT, timeout: 0.1, max_bytes: 0, exits: {}) }
      sleep(0.25)
    RUBY

    assert_empty(said)
  end

  def test_a_forked_copy_of_the_host_process_sends_no_signal
    session = shell
    start = now

    Process.wait(fork { session.close })

    # A stop would wait 2 s for the child, which it cannot see end.
    assert_operator(now - start, :<, 1.5)
    assert_equal(S::Exchange.new("", "", " 0"), ask(session, "END"))
  end
end
