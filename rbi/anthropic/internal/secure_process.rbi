# typed: strong

module Anthropic
  module Internal
    # @api private
    module SecureProcess
      class Error < StandardError
        sig { returns(Symbol) }
        attr_reader :code

        sig { returns(T.nilable(Integer)) }
        attr_reader :exit_code

        sig { returns(String) }
        attr_reader :stderr

        sig { returns(String) }
        attr_reader :output
      end

      class Program
        sig { returns(String) }
        attr_reader :file

        sig { returns(String) }
        attr_reader :argv0

        sig { returns(String) }
        attr_reader :name
      end

      class Programs
        sig { params(dirs: T::Array[SecureFS::TrustedPath]).returns(Programs) }
        def self.not_inside(dirs)
        end

        sig { params(path: String).returns(Program) }
        def at(path)
        end

        sig { params(name: String).returns(T.nilable(Program)) }
        def find(name)
        end
      end

      class Args
        sig { returns(T::Array[String]) }
        attr_reader :list
      end

      sig do
        params(
          template: String,
          values: T.any(String, SecureFS::TrustedPath, SecureFS::SubprocessPath)
        ).returns(Args)
      end
      def self.args(template, *values)
      end

      module Env
        class HostWithout < Data
          sig do
            params(
              names: T::Array[String],
              add: T::Hash[String, String]
            ).returns(T.attached_class)
          end
          def self.new(names:, add: {})
          end
        end

        class Exactly < Data
          sig do
            params(vars: T::Hash[String, String]).returns(T.attached_class)
          end
          def self.new(vars:)
          end
        end
      end

      class RunResult < Data
        sig { returns(Symbol) }
        attr_reader :exit

        sig { returns(String) }
        attr_reader :stdout
      end

      class Truncated < Data
        sig { returns(String) }
        attr_reader :head
      end

      sig do
        params(
          program: Program,
          args: Args,
          cwd: T.any(SecureFS::TrustedPath, SecureFS::SubprocessPath),
          timeout: Numeric,
          max_bytes: Integer,
          exits: T::Hash[Integer, Symbol]
        ).returns(T.any(RunResult, Truncated))
      end
      def self.run(program, args, cwd:, timeout:, max_bytes:, exits:)
      end

      class Exchange < Data
        sig { returns(String) }
        attr_reader :stdout

        sig { returns(String) }
        attr_reader :stderr

        sig { returns(String) }
        attr_reader :rest
      end

      class TruncatedExchange < Data
        sig { returns(String) }
        attr_reader :stdout_head

        sig { returns(String) }
        attr_reader :stderr_head

        sig { returns(String) }
        attr_reader :rest
      end

      class Session
        sig do
          params(
            program: Program,
            args: Args,
            env: T.any(Env::HostWithout, Env::Exactly),
            cwd: T.any(SecureFS::TrustedPath, SecureFS::SubprocessPath)
          ).returns(Session)
        end
        def self.start(program, args, env:, cwd:)
        end

        sig { returns(T::Boolean) }
        def closed?
        end

        sig do
          params(
            max_bytes: Integer,
            timeout: Numeric,
            blk: T.proc.params(marker: String).returns(String)
          ).returns(T.any(Exchange, TruncatedExchange))
        end
        def exchange(max_bytes:, timeout:, &blk)
        end

        sig { void }
        def close
        end
      end
    end
  end
end
