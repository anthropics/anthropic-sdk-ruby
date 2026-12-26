# typed: strong

module Anthropic
  module Internal
    # @api private
    module SecureFS
      class Error < StandardError
        sig { returns(Symbol) }
        attr_reader :code

        sig { returns(String) }
        attr_reader :path

        sig { returns(T.nilable(String)) }
        attr_reader :errno
      end

      class TrustedPath
        sig { params(path: T.any(Pathname, String)).returns(TrustedPath) }
        def self.trust(path)
        end

        sig { params(variable: String).returns(T.nilable(TrustedPath)) }
        def self.from_env(variable)
        end

        sig { returns(TrustedPath) }
        def self.home
        end

        sig { params(name: String).returns(TrustedPath) }
        def child(name)
        end

        sig { returns(String) }
        attr_reader :value
      end

      class Stat < Data
        sig { returns(Symbol) }
        attr_reader :kind

        sig { returns(Integer) }
        attr_reader :size

        sig { returns(Integer) }
        attr_reader :mtime_ns

        sig { returns(Integer) }
        attr_reader :ctime_ns

        sig { returns(T::Boolean) }
        attr_reader :executable
      end

      class Entry < Data
        sig { returns(String) }
        attr_reader :path

        sig { returns(Symbol) }
        attr_reader :kind

        sig { returns(Integer) }
        attr_reader :size

        sig { returns(Integer) }
        attr_reader :mtime_ns

        sig { returns(Integer) }
        attr_reader :ctime_ns

        sig { returns(T::Boolean) }
        attr_reader :executable
      end

      class Stream < Data
        sig do
          params(
            stream: T::Enumerable[String],
            max_bytes: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(stream:, max_bytes:)
        end
      end

      class TreeDir < Data
        sig { params(path: String).returns(T.attached_class) }
        def self.new(path:)
        end
      end

      class TreeFile < Data
        sig do
          params(path: String, executable: T::Boolean, content: String).returns(
            T.attached_class
          )
        end
        def self.new(path:, executable:, content:)
        end
      end

      class Root
        sig { params(dir: TrustedPath, replaced_files: Symbol).returns(Root) }
        def self.at(dir, replaced_files:)
        end

        sig { params(dir: TrustedPath, replaced_files: Symbol).returns(Root) }
        def self.ensure(dir, replaced_files:)
        end

        sig do
          params(
            dirs: T::Array[TrustedPath],
            path: String,
            replaced_files: Symbol
          ).returns([Root, String])
        end
        def self.locate(dirs, path, replaced_files:)
        end

        sig do
          params(path: String, max_bytes: T.nilable(Integer)).returns(
            T.nilable(String)
          )
        end
        def read(path, max_bytes:)
        end

        sig do
          params(
            path: String,
            blk:
              T
                .proc
                .params(size: Integer, chunks: T::Enumerator[String])
                .returns(T.anything)
          ).returns(T.anything)
        end
        def read_stream(path, &blk)
        end

        sig { params(path: String).returns(T.nilable(Stat)) }
        def stat(path)
        end

        sig do
          params(
            path: String,
            if_unlistable: Symbol,
            max_entries: T.nilable(Integer),
            max_depth: T.nilable(Integer),
            visit: T.proc.params(entry: Entry).returns(T.anything)
          ).void
        end
        def walk(path, if_unlistable:, max_entries:, max_depth:, &visit)
        end

        sig do
          params(
            path: String,
            data: T.any(String, Stream),
            if_exists: Symbol
          ).void
        end
        def write(path, data, if_exists:)
        end

        sig { params(path: String).void }
        def remove(path)
        end

        sig { params(path: String).void }
        def remove_tree(path)
        end

        sig { params(from: String, to: String).void }
        def rename(from, to)
        end

        sig do
          params(
            name: String,
            entries: T::Enumerable[T.any(TreeDir, TreeFile)],
            max_entries: T.nilable(Integer),
            max_total_bytes: T.nilable(Integer)
          ).returns(OwnedRoot)
        end
        def write_tree(name, entries, max_entries:, max_total_bytes:)
        end

        sig { params(name: String).returns(Root) }
        def ensure_root(name)
        end

        sig { params(name: String).returns(OwnedRoot) }
        def create_root(name)
        end

        sig { params(dirs: T::Array[TrustedPath]).returns(Root) }
        def with_read_only(dirs)
        end

        sig { params(path: String).returns(SubprocessPath) }
        def path_for_subprocess(path)
        end
      end

      class OwnedRoot < Root
        sig { void }
        def destroy
        end
      end

      class SubprocessPath
        sig { returns(String) }
        attr_reader :value
      end

      sig { params(path: TrustedPath).returns(T.nilable(String)) }
      def self.read_secret_file(path)
      end

      sig { params(path: TrustedPath).returns(T.nilable(String)) }
      def self.read_config_file(path)
      end

      sig { params(path: TrustedPath).returns(T.nilable(String)) }
      def self.read_unchecked_file(path)
      end

      sig { params(path: TrustedPath, data: String).void }
      def self.write_secret_file(path, data)
      end

      sig { params(path: TrustedPath).returns(File) }
      def self.open_upload_file(path)
      end

      sig do
        params(
          path: TrustedPath,
          data: T::Enumerable[String],
          if_exists: Symbol
        ).void
      end
      def self.write_download_file(path, data, if_exists:)
      end

      sig { params(path: String).returns(T::Array[String]) }
      def self.resolve_trusted(path)
      end

      sig do
        params(dirs: T::Array[TrustedPath]).returns(
          T.proc.params(resolved: String).returns(T::Boolean)
        )
      end
      def self.inside_any(dirs)
      end

      sig { params(name: String, windows: T::Boolean).returns(String) }
      def self.fold_name(name, windows)
      end
    end
  end
end
