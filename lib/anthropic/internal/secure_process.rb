# frozen_string_literal: true

# The one way to start a process and to signal one. There is no shell, no bare program name, no inherited environment
# and no call without a time limit and a cap on the output.
# POSIX only: on Windows and in a Ruby without fork every start is refused.
# An error that another thread raises into a call (Timeout, Thread#raise) stops the child and goes on as itself.
require "securerandom"
require_relative "secure_fs"

module Anthropic
  module Internal
    # @api private
    module SecureProcess
      class Error < StandardError
        MESSAGES = {
          invalid_argument: "not an argument this module accepts",
          cannot_start: "could not be started",
          timed_out: "ran longer than its time limit",
          unexpected_exit: "ended with an exit code that is not expected",
          killed: "was ended by a signal",
          closed: "is not running any more"
        }.freeze

        # A key of MESSAGES.
        attr_reader :code

        # Of unexpected_exit.
        attr_reader :exit_code

        # Bounded and terminal-safe. It may contain host paths.
        attr_reader :stderr

        # What stdout brought before an exchange failed or a run hit its time limit. Bounded and terminal-safe.
        attr_reader :output

        # program: the file name only. Empty in args.
        # fact: the exit code, the signal or the errno.
        def initialize(code, program, fact: nil, detail: nil, stderr: "", output: "")
          @code = code
          @exit_code = fact if code == :unexpected_exit
          @stderr = stderr
          @output = output
          message = "#{MESSAGES.fetch(code)}#{" (#{fact})" if fact}#{": #{detail}" if detail}"
          super(program.empty? ? message : "#{program} #{message}")
        end
      end

      # A program file to run. Only Programs makes one.
      class Program
        private_class_method :new

        # file: what the kernel gets, every link followed. argv0: what the program is told its name is.
        attr_reader :file, :argv0, :name

        def initialize(file, argv0, name)
          @file = file
          @argv0 = argv0
          @name = name
        end
      end

      # Makes every Program, none from a directory that untrusted parties can write.
      # It looks at no "#!" line and no cwd.
      class Programs
        private_class_method :new

        def initialize(dirs)
          @not_inside = dirs
        end

        # dirs: what untrusted parties can write, such as the workdir.
        def self.not_inside(dirs) = new(dirs)

        # A fixed absolute path, such as /bin/bash.
        # It must not lead into a not_inside directory or through a link in one.
        def at(path)
          name = File.basename(Rules.literal(path, "the path"))
          raise Rules.invalid("the program is not an absolute path", name) unless path.start_with?("/")

          untrusted = untrusted(name)
          places = Rules.places_of(path)
          detail = "the program is inside a not_inside directory, or a link on the way to it is"
          raise Rules.invalid(detail, name) if untrusted.call(places)

          Program.__send__(:new, places.first, path, name)
        rescue SystemCallError, SecureFS::Error => e
          raise Rules.cannot_start(name, e), cause: nil
        end

        # The first program of that name on the host PATH, or nil. What at would refuse is passed over.
        def find(name)
          untrusted = untrusted(Rules.literal(name, "the name"))
          Rules.kept_entries("PATH", ENV.fetch("PATH", "")).each do |dir|
            places = Rules.places_of("#{dir}/#{name.b}")
            file = places.first
            next if untrusted.call(places) || !File.file?(file) || !File.executable_real?(file)

            return Program.__send__(:new, file, name, name)
          rescue SystemCallError, SecureFS::Error
            next
          end
          nil
        end

        private

        # Whether one of these places is inside one of the directories.
        def untrusted(name)
          inside = SecureFS.inside_any(@not_inside)
          ->(places) { places.any?(&inside) }
        rescue SecureFS::Error
          raise Rules.invalid("a not_inside directory could not be resolved", name), cause: nil
        end
      end

      # An argument list that only args can build.
      class Args
        private_class_method :new

        attr_reader :list

        def initialize(list)
          @list = list.freeze
        end
      end

      # The literal text is split on whitespace and trusted. Each {} takes a value, which is one argument and meets no
      # shell. A value that starts with "-" is refused unless literal text is attached in front of it: --regexp={}.
      def self.args(template, *values)
        literals = Rules.literal(template, "the template").split("{}", -1)
        literals = [""] if literals.empty?
        places = literals.size - 1
        detail = "the template has #{places} places for #{values.size} values"
        raise Rules.invalid(detail) unless places == values.size

        list = []
        literals.each_with_index do |literal, i|
          words = literal.empty? ? [""] : literal.split(/\s+/, -1)
          # The first word touches the value before it, the last word touches the value after it.
          if i.positive? && (words.shift != "" || (words.empty? && i < places))
            raise Rules.invalid("value #{i} must be followed by whitespace")
          end
          prefix = i < places ? words.pop : ""
          list.concat(words.reject(&:empty?))
          break if i == places

          value = values[i]
          refuse = ->(why) { raise Rules.invalid("value #{i + 1} #{why}") }
          text = value.is_a?(TrustedPath) || value.is_a?(SubprocessPath) ? value.value : value
          # A value from JSON that nobody looked at can be a number or a list, and the rules below are about strings.
          refuse.call("is not a String, a TrustedPath or a SubprocessPath") unless text.is_a?(String)
          refuse.call("contains a NUL") if text.include?("\0")
          # With nothing but dashes in front, the value would choose the option.
          refuse.call("would name the option itself") if prefix.match?(/\A-+\z/)
          if prefix.empty? && text.start_with?("-")
            refuse.call("starts with '-'. Attach it to literal text, as in --option={} or ./{}")
          end
          list << (prefix + text)
        end
        Args.__send__(:new, list)
      end

      # What the child of a Session sees. PATH and the loader's variables lose their empty and relative entries.
      # What a program reads for itself (PYTHONPATH, BASH_ENV) is handed on.
      module Env
        # The host's variables without names. An entry is a name, or a prefix that ends in "*". This is no boundary.
        HostWithout = Data.define(:names, :add) { def initialize(names:, add: {}) = super }

        # These, and a PATH if they have none. Here and in add, an empty name, "=" in a name and a NUL are refused.
        Exactly = Data.define(:vars)
      end

      RunResult = Data.define(:exit, :stdout)

      # A cut result has a head and no stdout, so that it cannot be read as a whole one.
      Truncated = Data.define(:head)

      # Starts the program with an empty stdin, a short list of variables and a fixed PATH, and waits for its end.
      # exits: the expected exit codes, and what each one means: {0 => :found, 1 => :nothing}. Any other one raises.
      def self.run(program, args, cwd:, timeout:, max_bytes:, exits:)
        name = program.name
        Rules.check_timeout(timeout, name)
        Rules.check_max_bytes(max_bytes, name)

        child = Child.new(is_session: false)
        # At the cap the child is stopped, and the result is the head.
        stdout = Head.new(max_bytes)
        # Read to the end even when full, so that a noisy child never blocks on a full pipe.
        stderr = Head.new(STDERR_MAX_BYTES)
        begin
          child.start(program, args, Rules.minimal_env, cwd, stdout.method(:add), stderr.method(:add))
          in_time = child.wait(timeout) { stdout.overflowed }
        ensure
          child.stop
        end

        raise Error.new(:timed_out, name, output: stdout.text, stderr: stderr.text) unless in_time
        return Truncated.new(stdout.text) if stdout.overflowed

        raise child.ending(name, stderr: stderr.text) unless exits.key?(child.exit_code)

        RunResult.new(exits[child.exit_code], stdout.text)
      end

      # rest: what follows the marker on its line of stdout.
      Exchange = Data.define(:stdout, :stderr, :rest)

      # max_bytes counts for each stream, and the head is kept.
      TruncatedExchange = Data.define(:stdout_head, :stderr_head, :rest)

      # A program that stays, such as a shell, and answers one exchange after the other.
      class Session
        private_class_method :new

        def initialize(program, args, env, cwd)
          @name = program.name
          @child = Child.new(is_session: true)
          @turn = Mutex.new
          @closed = false
          # Of the exchange in flight, for stdout and stderr. Output that nobody waits for, such as a background job's,
          # is read and dropped, so that its writer never blocks.
          @answers = []
          out, err = [0, 1].map { |i| ->(chunk) { @answers[i]&.add(chunk) } }
          @child.start(program, args, Rules.session_env(env), cwd, out, err)
        rescue Exception # rubocop:disable Lint/RescueException
          # Also when another thread raises an error into this call (Timeout, Thread#raise), which then goes on.
          @child.stop
          raise
        end

        # Raises if the child cannot be started.
        def self.start(program, args, env:, cwd:) = new(program, args, env, cwd)

        # True from a time limit, an error raised into an exchange, close or the exit of the child on.
        def closed? = @child.stopped

        # Writes what the block returns, then reads stdout and stderr, each up to the marker and the end of its line.
        # Calls run one at a time. A time limit, a raised error or the end of the child closes the session.
        def exchange(max_bytes:, timeout:)
          @turn.synchronize do
            Rules.check_timeout(timeout, @name)
            Rules.check_max_bytes(max_bytes, @name)
            # Fresh for every call, and nothing in it needs quoting in a shell. This rules out a match by accident, not
            # one on purpose: the child can read the marker, and so can whatever an earlier call left running.
            marker = "end-#{SecureRandom.hex(16)}"
            input = yield(marker)
            if closed?
              @child.stop # waits for a stop that is in progress
              raise Error.new(:closed, @name)
            end

            answers = Array.new(2) { Answer.new(marker, max_bytes) }
            begin
              @child.synchronize { @answers = answers }
              @child.write(input)
              in_time = @child.wait(timeout) { answers.all?(&:rest) }
            ensure
              @child.synchronize { @answers = [] }
              # Also after an error from another thread. The answer was not read, so the next one would be wrong.
              @child.stop unless answers.all?(&:rest)
            end
            stdout, stderr = answers.map(&:text)
            unless answers.all?(&:rest)
              raise @child.ending(@name, output: stdout, stderr: stderr) if in_time && !@closed

              raise Error.new(in_time ? :closed : :timed_out, @name, output: stdout, stderr: stderr)
            end

            type = answers.any? { _1.output.overflowed } ? TruncatedExchange : Exchange
            type.new(stdout, stderr, answers[0].rest)
          end
        end

        # Stops the child and what it started, any number of times. Returns once they are gone, and never raises.
        def close
          # The exchange in flight hears why once the stop is over.
          @closed = true
          @child.stop
          nil
        end
      end

      # One spawned process and what it started. Its threads do the waiting, and a caller waits on @changed only.
      class Child
        # The children have a session of their own, so the end of the host does not reach them by itself. The exit hook
        # stops them, and the watchdogs do if a signal kills the host: a trap would change what the signal does to it.
        LIVE = {} # rubocop:disable Style/MutableConstant
        LIVE_LOCK = Mutex.new

        def self.hook = LIVE_LOCK.synchronize { @hook ||= at_exit { stop_all } }

        # Nothing here may wait.
        def self.stop_all
          @all_stopped = true
          sweep(LIVE_LOCK.synchronize { LIVE.keys }) { LINUX ? Processes.proc_table : [] }
        end

        # The block lists the processes. A listing misses what starts while it is made. So on Linux another one follows
        # until it adds nothing, because a process that got SIGKILL starts no more.
        def self.sweep(children)
          deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + REAP
          more = true
          while more
            table = yield
            more = children.map { _1.sweep(table) }.any? && LINUX &&
                   Process.clock_gettime(Process::CLOCK_MONOTONIC) < deadline
          end
        end

        def self.all_stopped? = @all_stopped

        # A stop has begun, which the child's own exit begins too.
        attr_reader :stopped

        # is_session: stdin is a pipe, and a stop also finds what has left the group. Else stdin is empty.
        def initialize(is_session:)
          @is_session = is_session
          # Guards everything below.
          @lock = Mutex.new
          @changed = ConditionVariable.new
          @pid = nil
          @owner = nil
          # Kills the group once this process is gone.
          @watchdog = nil
          @exited = false
          @stopped = false
          @stop_is_over = false
          @status = nil
          @stdin = nil
          @pipes = []
          @open_pipes = 0
          # What the sweep signaled, by pid.
          @found = {}
        end

        # out, err: who gets the chunks, under the lock.
        def start(program, args, env, cwd, out, err)
          theirs = []
          raise Rules.cannot_start(program.name, nil, "Windows is not supported") if WINDOWS
          raise Rules.cannot_start(program.name, nil, "Ruby has no fork") unless Process.respond_to?(:fork)
          # Asked by class: other objects have a reader named value too.
          unless cwd.is_a?(TrustedPath) || cwd.is_a?(SubprocessPath)
            raise Rules.invalid("cwd is not a TrustedPath or a SubprocessPath", program.name)
          end

          # An error raised into this thread by another one (Timeout, Thread#raise) waits until the pid is on record.
          Thread.handle_interrupt(Object => :never) do
            stdin_read, @stdin = IO.pipe.tap { theirs << _1[0] } if @is_session
            readers = [out, err].map { |take| IO.pipe.tap { theirs << _1[1] } + [take] }
            @pipes = readers.map(&:first)
            Child.hook
            @pid = spawn(
              env,
              # Only as a pair does the program never mean a shell command.
              [program.file, program.argv0],
              *args.list,
              unsetenv_others: true,
              chdir: cwd.value,
              in: stdin_read || File::NULL,
              out: readers[0][1],
              err: readers[1][1]
            )
            @owner = Process.pid
            @open_pipes = readers.size
            LIVE_LOCK.synchronize { LIVE[self] = true }
            # The hook may have run between the spawn and the line above, if this is not the main thread.
            # Ruby lets this block come to its end first.
            Child.stop_all if Child.all_stopped?
            start_watchdog
            readers.each { |pipe, _, take| thread { read(pipe, take) } }
            thread { reap }
          end
        rescue SystemCallError => e
          destroy_pipes
          # ENOENT does not say which of the two is missing.
          detail = "the working directory is missing" unless File.directory?(cwd.value)
          raise Rules.cannot_start(program.name, e, detail), cause: nil
        ensure
          theirs.each(&:close)
        end

        def synchronize(&) = @lock.synchronize(&)

        # Returns at once. A child that does not read must not hold up the caller.
        def write(data)
          thread do
            @stdin.write(data)
          rescue IOError, SystemCallError
            nil # the child went away, which the thread that waits for it reports
          end
        end

        # Blocks until the child is gone and its output has been read, or until someone stops it or the block says so.
        # false: the time is over.
        def wait(timeout)
          deadline = now + timeout
          synchronize do
            next false unless wait_until(timeout) { @exited || @stopped || yield }
            next true unless @exited

            # Its last output is still being read, and what it left behind is still being stopped.
            wait_until(deadline - now) { (@open_pipes.zero? && @stop_is_over) || yield }
          end
        end

        # Stops the child and what it started, any number of times, and returns once that is over.
        def stop
          # A forked copy of the host has no thread that would notice the end of the child. After the exit hook there is
          # nothing to add, and that thread is being ended itself.
          stop_tree if @owner == Process.pid && !Child.all_stopped?
          # The pipes stay open until the end, read and dropped: a writer would die of a broken pipe, and the shell that
          # started it would go on.
          destroy_pipes
        end

        def exit_code = @status&.exitstatus

        # The error for a child that ended by itself.
        def ending(name, **facts)
          signal = @status&.termsig&.then { Signal.signame(_1)&.prepend("SIG") || _1 } || "unknown"
          Error.new(exit_code ? :unexpected_exit : :killed, name, **facts, fact: exit_code || signal)
        end

        # Sends SIGKILL to the group and to every process in the table that descends from the leader or (Linux) is in
        # its session. For a Session, returns whether one of them is new.
        def sweep(table)
          # After a fork of the host the child belongs to the process that started it.
          return false unless @owner == Process.pid

          # Until the leader is reaped the number is ours. After that it stays reserved while its group or its session
          # has members, so a process that answers to it now is a stranger.
          ours = !@exited || !signal(@pid, 0)
          found = {}
          before = nil
          until before == found.size
            before = found.size
            table.each do |row|
              found[row.pid] = row if found.key?(row.ppid) || (ours && [row.ppid, row.session].include?(@pid))
            end
          end
          before = @found
          @found = before.merge(found)
          # To each by its own number as well, or one that leaves the group right after the listing would get none.
          # One that belongs to another user does not count: it goes on, and so would the listings.
          sent = ours ? [-@pid, *found.keys].select { signal(_1, :KILL) || !signal(_1, 0) } : []
          kill_watchdog
          @is_session && ((sent & found.keys) - before.keys).any?
        end

        private

        # A new session: the child leads a group that can be signaled as one, and has no terminal to prompt on.
        # Process.spawn cannot ask for one, so the call is made between a fork and the exec.
        def spawn(*command, **options)
          said, says = IO.pipe
          pid = fork do
            Process.setsid
            exec(*command, **options)
          rescue SystemCallError => e
            says.write(e.errno)
          ensure
            exit!(127) # not exit: the hooks of the host are not for this process to run
          end
          says.close
          # The exec closes the other end, so this returns when the program runs or cannot.
          errno = said.read
          return pid if errno.empty?

          Process.detach(pid) # not wait, which raises ECHILD where the host ignores SIGCHLD
          raise SystemCallError.new(nil, errno.to_i)
        ensure
          [said, says].each { _1&.close }
        end

        def start_watchdog
          # Its stdin ends once this process and its forked copies have, whatever ends them. It keeps the output open,
          # because a pipe that nobody reads ends a writer with SIGPIPE, and the shell that started it then goes on.
          @watchdog = IO.popen(
            ["/bin/sh", "-c", "read _; kill -KILL -$0", @pid.to_s],
            "w",
            unsetenv_others: true,
            pgroup: true,
            chdir: "/",
            out: @pipes[0],
            err: @pipes[1]
          )
        rescue SystemCallError
          nil # the child runs without one
        end

        def kill_watchdog
          signal(@watchdog.pid, :KILL) if @watchdog
        rescue IOError
          nil # closed: a stop in another thread has killed it
        end

        def reap
          # nil: the status is lost. The host ignores SIGCHLD, or other code has reaped the child.
          status =
            begin
              Process.wait2(@pid)[1]
            rescue Errno::ECHILD
              nil
            end
          # What the child wrote last is still in the pipes, and they end once it is read. Only a process that no sweep
          # finds can keep them open.
          drained = now + DRAIN
          synchronize do
            @status = status
            @exited = true
            @changed.broadcast
          end
          stop_tree
          synchronize { wait_until(drained - now) { @open_pipes.zero? } }
          destroy_pipes
        end

        def read(pipe, take)
          buffer = String.new(capacity: READ_CHUNK_BYTES)
          loop do
            pipe.readpartial(READ_CHUNK_BYTES, buffer)
            synchronize do
              take.call(buffer)
              @changed.broadcast
            end
          end
        rescue IOError, SystemCallError
          nil # the end, or destroy_pipes closed the pipe under this thread
        ensure
          synchronize do
            @open_pipes -= 1
            @changed.broadcast
          end
        end

        # A thread that is blocked on one of them wakes up with an error.
        def destroy_pipes = [@stdin, *@pipes].compact.each(&:close)

        # Runs once. Whoever comes second waits for the first.
        def stop_tree
          # An error from another thread waits, at most REAP: a stop that is cut short leaves processes behind, and
          # whoever waits for its end.
          Thread.handle_interrupt(Object => :never) do
            first = synchronize do
              @changed.broadcast
              next false if @stopped

              @stopped = true
            end
            next synchronize { @changed.wait(@lock) until @stop_is_over } unless first

            begin
              # Once a parent is gone, nothing leads to a child that left the group, and a ps has nothing to go by.
              lists = @is_session && (LINUX || !@exited)
              Child.sweep([self]) do
                next [] unless lists

                LINUX ? Processes.proc_table : Processes.ps_table
              end
              # So that the leader and what was listed are gone when the call returns. A process that is stuck in the
              # kernel does not die on time, and the caller's time limit still has to hold.
              deadline = now + REAP
              sleep(POLL) while left? && now < deadline
            ensure
              LIVE_LOCK.synchronize { LIVE.delete(self) }
              synchronize do
                @stop_is_over = true
                @changed.broadcast
              end
              # It sets $? for its thread. Last, because this raises once the host is exiting.
              thread { @watchdog.close } if @watchdog
            end
          end
        end

        # Whether the leader, or something that the sweep signaled, is still running.
        def left?
          return true if !@exited || (!LINUX && signal(-@pid, 0))

          @found.each_value.any? do |row|
            next signal(row.pid, 0) unless LINUX

            # A process that has ended answers to signal 0 until it is reaped, and in a container nobody may ever reap
            # it. So Linux looks at the state.
            Processes.read_proc(row.pid).then { _1 && _1.start == row.start && !_1.over }
          end
        end

        # false: it did not get the signal. With 0, which only asks: nobody is there.
        def signal(pid, name)
          # 0 is this process's own group, 1 is init, -1 is everything this user runs.
          return false if pid.abs <= 1

          Process.kill(name, pid)
          true
        rescue Errno::EPERM
          name.eql?(0) # somebody is there, and belongs to another user
        rescue SystemCallError
          false
        end

        # Under the lock, which it gives up while it waits. false: the time is over.
        def wait_until(seconds) # rubocop:disable Naming/PredicateMethod
          deadline = now + seconds
          until yield
            left = deadline - now
            return false unless left.positive?

            @changed.wait(@lock, left)
          end
          true
        end

        def thread(&body)
          # A new thread starts with the mask of the one that made it.
          thread = Thread.new { Thread.handle_interrupt(Object => :immediate, &body) }
          thread.report_on_exception = false
        end

        def now = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      end

      module Processes
        module_function

        # start tells a process from a later one with the same pid. over: it has ended and only waits to be reaped.
        Row = Struct.new(:pid, :ppid, :session, :start, :over)

        # nil: it is gone.
        def read_proc(pid)
          stat = File.binread("/proc/#{pid}/stat")
          bracket = stat.rindex(")")
          return if bracket.nil?

          # The name, in brackets, can hold anything. After the last bracket come the state, the parent, the group and
          # the session. The start time is the 20th.
          fields = stat[(bracket + 2)..].split
          Row.new(pid.to_i, *fields.values_at(1, 3).map(&:to_i), fields[19], %w[Z X].include?(fields[0]))
        rescue SystemCallError
          nil
        end

        # Linux. Starts no process and does not wait, so the exit hook can use it too.
        def proc_table
          # A /proc that was mounted for another pid namespace has other numbers for the same processes, so a signal
          # would go to a stranger.
          return [] unless File.readlink("/proc/self") == Process.pid.to_s

          Dir.children("/proc").grep(/\A\d+\z/).filter_map { read_proc(_1) }
        rescue SystemCallError
          []
        end

        # Elsewhere. Some ps read "pid=,ppid=" as one column with a heading, so each has its own -o.
        def ps_table
          text = +""
          ps = Child.new(is_session: false)
          ps.start(
            Program.__send__(:new, "/bin/ps", "/bin/ps", "ps"),
            SecureProcess.args("-A -o pid= -o ppid= -o lstart="),
            {"LC_ALL" => "C", "TZ" => "UTC"},
            TrustedPath.trust("/"),
            ->(chunk) { text << chunk },
            ->(_) {}
          )
          ps.wait(PS) { false }
          rows = text.scan(/^\s*(\d+)\s+(\d+)\s+(.+)$/)
          rows.map { |*numbers, start| Row.new(*numbers.map(&:to_i), -1, start, false) }
        rescue Error
          []
        ensure
          ps.stop
        end
      end

      # What the classes and the calls above share: the environment, text, limits and errors.
      module Rules
        module_function

        # A short allow-list and a fixed PATH. No HOME.
        def minimal_env = ENV.slice(*%w[LANG LC_ALL LC_CTYPE TZ TMPDIR]).merge("PATH" => FALLBACK_PATH)

        def session_env(env)
          own = env.is_a?(Env::Exactly) ? env.vars : env.add
          if own.any? { |name, value| name.b.match?(/\A\z|[=\0]/) || value.b.include?("\0") }
            raise invalid("a variable has an empty name, '=' or a NUL in its name, or a NUL in its value")
          end
          given = env.vars if env.is_a?(Env::Exactly)
          # As bytes: the names in ENV have the encoding of the locale, and outside ASCII two encodings are never equal.
          given ||= ENV.reject do |name, _|
            env.names.any? { _1.end_with?("*") ? name.b.start_with?(_1.b.chop) : name.b == _1.b }
          end.merge(env.add)
          vars = given.to_h do |name, value|
            loader = name.b.match?(LOADER_PATH) || name.b.match?(LOADER_FILES)
            next [name, value] unless name == "PATH" || loader

            # A variable of the loader's of which nothing is left is not passed on.
            kept = kept_entries(name, value).join(":")
            [name, kept.empty? ? (FALLBACK_PATH if name == "PATH") : kept]
          end
          {"PATH" => FALLBACK_PATH}.merge(vars)
        end

        # Where the loader looks for the libraries of a program, and which files it pulls in, before the program runs a
        # line of its own. The DYLD_ names are those of macOS.
        LOADER_PATH = /\A(LD_LIBRARY|DYLD_([A-Z]+_)?(LIBRARY|FRAMEWORK))_PATH\z/
        LOADER_FILES = /\A(LD_PRELOAD|LD_AUDIT|DYLD_INSERT_LIBRARIES)\z/

        # An empty or relative entry means the working directory. glibc takes ";" in its search path too, " " in
        # LD_PRELOAD. It looks for a file name with no slash on that path, not in the working directory, so it stays.
        def kept_entries(name, value)
          between = name == "LD_PRELOAD" ? /[: ]/ : ":"
          between = /[:;]/ if name.match?(LOADER_PATH)
          bare = name.match?(/\ALD_(PRELOAD|AUDIT)\z/)
          # As bytes: split raises on a value that is not valid UTF-8.
          value.b.split(between).select { _1.start_with?("/") || (bare && _1.match?(%r{\A[^/]+\z})) }
        end

        # String sequences (DCS, SOS, OSC, PM, APC) end at BEL, at ST or with their line, so none swallows the rest.
        # Every ESC and C1 character is matched by some branch, so the text that is left cannot form a sequence again.
        UNPRINTABLE = Regexp.union(
          /\e[PX\]^_][^\a\e\u009c\n]*(?:\a|\e\\|\u009c)?/,
          %r{\e\[[0-?]*[ -/]*[@-~]}, # CSI
          %r{\e[ -/]*[0-~]}, # every other escape
          /[\u0000-\u0008\u000b-\u001f\u007f-\u009f]/ # control characters, except tab and newline
        )

        def to_text(bytes) = bytes.dup.force_encoding(Encoding::UTF_8).scrub("�").gsub(UNPRINTABLE, "")

        def check_timeout(timeout, program)
          return if (0.001..MAX_TIMEOUT).cover?(timeout)

          raise invalid("timeout must be a number of seconds from 0.001 to #{MAX_TIMEOUT}", program)
        end

        # 0 is a cap like any other. From 2**63 on the thread that reads would end without a word.
        def check_max_bytes(max_bytes, program)
          return if max_bytes.is_a?(Integer) && (0...(2**53)).cover?(max_bytes)

          raise invalid("max_bytes must be a whole number that is not negative", program)
        end

        def invalid(detail, program = "") = Error.new(:invalid_argument, program, detail: detail)

        # Ruby's own error names the path, so only its errno is kept. error: nil where there is none.
        def cannot_start(program, error, detail = nil)
          errno = error.is_a?(SecureFS::Error) ? error.errno : error.class.name[/\AErrno::(.+)/, 1]
          Error.new(:cannot_start, program, fact: errno, detail: detail)
        end

        # The test is that it is frozen, so a key of parsed JSON, a value of ENV and what a call froze get past it.
        def literal(text, what)
          raise invalid("#{what} must be a literal in the source") unless text.frozen?

          text
        end

        # Where a path leads, then where each link on the way sits. Fails if nothing is there.
        def places_of(path)
          File.stat(path)
          SecureFS.resolve_trusted(path)
        end
      end

      # Keeps the first bytes and counts the rest as overflow.
      class Head
        attr_reader :overflowed

        def initialize(max_bytes)
          @room = max_bytes
          @bytes = String.new(encoding: Encoding::BINARY)
          @overflowed = false
        end

        def add(chunk)
          @overflowed = true if chunk.bytesize > @room
          @bytes << chunk.byteslice(0, @room)
          @room -= [chunk.bytesize, @room].min
        end

        def text = Rules.to_text(@bytes)
      end

      # What one stream brings of an exchange.
      class Answer
        # output: what came before the marker. rest: what follows it on its line, once the line is over.
        attr_reader :output, :rest

        def initialize(marker, max_bytes)
          @output = Head.new(max_bytes)
          @rest = nil
          @marker = marker.b
          # From the marker on. Until it comes, the last bytes, which may be its start.
          @held = "".b
        end

        def add(chunk)
          return if @rest

          bytes = @held + chunk
          at = bytes.index(@marker)
          before = at || [0, bytes.bytesize - @marker.bytesize + 1].max
          @output.add(bytes.byteslice(0, before))
          @held = bytes.byteslice(before..)
          return unless at

          line = @held.byteslice(@marker.bytesize, REST_MAX_BYTES)
          @rest = Rules.to_text(line[/\A[^\n]*/]) if line.include?("\n") || line.bytesize == REST_MAX_BYTES
        end

        # The output. If the marker never came, all that did.
        def text
          @output.add(@held) unless @held.include?(@marker)
          @output.text
        end
      end

      TrustedPath = SecureFS::TrustedPath
      SubprocessPath = SecureFS::SubprocessPath
      WINDOWS = SecureFS::WINDOWS
      LINUX = SecureFS::LINUX
      STDERR_MAX_BYTES = 8 * 1024
      REST_MAX_BYTES = 1024
      READ_CHUNK_BYTES = 64 * 1024
      MAX_TIMEOUT = ((2**31) - 1) / 1000.0 # in seconds, like the four below
      DRAIN = 2.0 # how long a process outside the group may hold the pipes open after the child has exited
      REAP = 2.0 # how long what got SIGKILL has to disappear before the call returns without it
      POLL = 0.02 # how often that wait looks whether they are gone
      PS = 0.5 # how long the listing may take where it needs a process of its own
      # The PATH of every child process of run, and of a session with nothing left of its own. To glibc and to bash an
      # empty PATH means the working directory, and without one bash takes the PATH it was built with.
      FALLBACK_PATH = "/usr/bin:/bin"

      private_constant :Child, :Processes, :Rules, :Head, :Answer, :TrustedPath, :SubprocessPath
      private_constant(*constants.grep(/\A[A-Z_]+\z/))
    end
  end
end
