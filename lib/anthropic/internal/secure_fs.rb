# frozen_string_literal: true

# The one way to the file system. An untrusted path is checked inside the call that uses it.
# - Confinement: no call on a Root reaches anything outside it. Against code that writes in the root in the middle of a
#   call, this holds only on Linux with /proc.
# - Read-only directories: no call changes what the caller marked. This does not hold against such code, or against
#   whoever can rename the directory.
# - Secrets and modes: what a call creates is owner-only, whatever the umask is, but for a download. A secret or config
#   file that another user could have written is refused. Its parent directories are not checked, and the root user
#   skips the owner check.
# - Bounds: a call ends and stays within its caps, but not against such code. read_unchecked_file, open_upload_file and
#   write_download_file have none.
# - Terminal-safe text: what a call returns holds no character that a terminal acts on, but for the path from locate.
# - Windows: it has no owners and none of these modes, so Secrets and modes does not hold. Nor does Read-only
#   directories for a path that goes through a link.
require "fileutils"
require "json"
require "rbconfig"
require "securerandom"

module Anthropic
  module Internal
    # @api private
    module SecureFS
      class Error < StandardError
        MESSAGES = {
          invalid_path: "not a path this module accepts",
          escapes_root: "path leads outside the root",
          not_found: "no such file or directory",
          exists: "already exists",
          not_a_file: "not a regular file",
          not_a_directory: "not a directory",
          read_only: "inside a read-only directory",
          too_large: "larger than the limit",
          limit_exceeded: "more entries or bytes than the limit",
          insecure_permissions: "owner or permissions are too open",
          io: "file system error"
        }.freeze
        private_constant :MESSAGES

        # @return [Symbol] a key of MESSAGES
        attr_reader :code

        # @return [String] the path as the caller wrote it, made printable
        attr_reader :path

        # @return [String, nil] the name of the OS error, such as "EACCES". Only with the code :io
        attr_reader :errno

        # @param code [Symbol]
        # @param path [String]
        # @param errno [String, nil]
        # @param detail [String, nil]
        def initialize(code, path, errno: nil, detail: nil)
          @code = code
          @path = Lookup.utf8(path).scrub("\uFFFD").gsub(UNPRINTABLE, "\uFFFD")
          @errno = errno
          text = "#{MESSAGES.fetch(code)}#{" (#{errno})" if errno}: #{JSON.generate(@path)}"
          super(detail ? "#{text}. #{detail}" : text)
        end
      end

      # A location chosen by someone the program trusts. The only way to name a place that is not inside a Root.
      class TrustedPath
        private_class_method :new

        # States that whoever chose this string may point anywhere the process can reach.
        #
        # @param path [Pathname, String]
        # @return [TrustedPath]
        def self.trust(path) = new(path)

        # The value of an environment variable, trimmed. Unset or empty is nil.
        #
        # @param variable [String]
        # @return [TrustedPath, nil]
        def self.from_env(variable)
          # As bytes: a string method raises on a value that is not valid UTF-8.
          value = ENV[variable]&.b&.gsub(/\A[ \t\r\n]+|[ \t\r\n]+\z/, "")
          value.nil? || value.empty? ? nil : new(value)
        end

        # @return [TrustedPath]
        def self.home
          new(File.expand_path("~"))
        rescue ArgumentError
          raise Error.new(:invalid_path, "~", detail: "the home directory is not known"), cause: nil
        end

        # One more name, from anyone. A link at the name is followed.
        #
        # @param name [String]
        # @return [TrustedPath]
        def child(name) = self.class.__send__(:new, File.join(value, Lookup.parse_name(name)))

        # To show to someone, or to hand to a process.
        #
        # @return [String]
        attr_reader :value

        private

        def initialize(path)
          # Not expand_path: "~" is an ordinary name here. As bytes: the path need not be valid UTF-8.
          absolute = File.absolute_path(path).b
          # absolute_path keeps every separator at the start, and only Windows reads two in its own way.
          @value = Lookup.utf8(WINDOWS ? absolute : absolute.sub(%r{\A/+}n, "/")).freeze
        end
      end

      # kind is :file, :dir or :other.
      Stat = Data.define(:kind, :size, :mtime_ns, :ctime_ns, :executable)

      # kind is :file, :dir, :link or :other.
      Entry = Data.define(:path, :kind, :size, :mtime_ns, :ctime_ns, :executable)

      # A write that is refused before it starts never touches the stream, so the caller closes it.
      Stream = Data.define(:stream, :max_bytes)

      TreeDir = Data.define(:path)
      TreeFile = Data.define(:path, :executable, :content)

      # A directory that untrusted paths cannot leave. A path is relative and from anyone, and "" is the root.
      class Root
        private_class_method :new

        # The directory at a trusted path. Links on the way are followed, so no untrusted party may write on the way.
        #
        # @param dir [TrustedPath]
        # @param replaced_files [Symbol] :keep_permissions or :owner_only. A replaced file keeps its mode, for a tree
        #   that people edit too, or becomes 0600. A new file is owner-only
        # @return [Root]
        def self.at(dir, replaced_files:)
          top = Lookup.trusted(dir)
          keep = replaced_files == :keep_permissions
          new(Lookup::State.new(top: top, floor: [], keep_permissions: keep, read_only: []))
        end

        # The same, created owner-only with any missing parents.
        # One that is there is taken as it is, owner and mode too.
        #
        # @param dir [TrustedPath]
        # @param replaced_files [Symbol]
        # @return [Root]
        def self.ensure(dir, replaced_files:)
          FileUtils.mkdir_p(Lookup.trusted(dir), mode: DIR_MODE)
          at(dir, replaced_files: replaced_files)
        rescue Errno::EEXIST, Errno::ENOENT, Errno::ELOOP
          # Something that is no directory is there or on the way. Which errno says so differs between runtimes.
          raise Error.new(:not_a_directory, dir.value), cause: nil
        rescue SystemCallError => e
          raise Lookup.translate(e, dir.value), cause: nil
        end

        # The first of dirs that holds path, and the way from there. A relative path starts at the first.
        #
        # @param dirs [Array<TrustedPath>]
        # @param path [String]
        # @param replaced_files [Symbol]
        # @return [Array(Root, String)]
        def self.locate(dirs, path, replaced_files:)
          tops = dirs.map { Lookup.trusted(_1) }
          absolute = path.b.match?(WINDOWS ? %r{\A(?:[A-Za-z]:)?[\\/]} : %r{\A/})
          names = absolute || tops.empty? ? [] : Lookup.split_path(tops.first)
          Lookup.split_path(path).each { |part| part == ".." ? names.pop : names << part }
          dirs.zip(tops) do |dir, top|
            [top, Lookup.quietly { File.realpath(top) } || top].each do |spelling|
              prefix = Lookup.split_path(spelling)
              next unless Lookup.starts_with?(names, prefix)

              return [at(dir, replaced_files: replaced_files), names.drop(prefix.size).join("/")]
            end
          end
          raise Error.new(:escapes_root, path)
        end

        # The whole file, or nil if there is none.
        #
        # @param path [String]
        # @param max_bytes [Integer, nil]
        # @return [String, nil] binary
        def read(path, max_bytes:)
          Lookup.with_file(state, path) { Lookup.read_capped(_1, max_bytes || Float::INFINITY, path) }
        rescue Error => e
          Lookup.absent(e)
        end

        # The file in chunks, or nil if there is none. It is closed when the block ends. nil from the block cannot be
        # told from no file.
        #
        # @param path [String]
        # @yieldparam size [Integer]
        # @yieldparam chunks [Enumerator<String>] binary
        # @return [Object, nil] what the block returns
        def read_stream(path)
          # A not_found that the block itself raises does not mean that there is no file.
          opened = false
          Lookup.with_file(state, path) do |file, size|
            opened = true
            yield(size, file.each(nil, 64 * 1024))
          end
        rescue Error => e
          opened ? raise : Lookup.absent(e)
        end

        # What is at the path, or nil if nothing is.
        #
        # @param path [String]
        # @return [Stat, nil]
        def stat(path)
          Lookup.lookup(state, Lookup.parse_path(path), path, follow_leaf: true) do |dir, leaf|
            stat = File.lstat(dir.at(leaf || "."))
            Stat.new(kind: Lookup.kind_of(stat), **Lookup.info_of(stat))
          end
        rescue Error => e
          Lookup.absent(e)
        end

        # Calls the block for every entry below path, sorted, parents first. Links are reported and never entered. The
        # block can return :skip to stay out of a directory, or :stop. A directory more than 128 levels down is refused.
        #
        # @param path [String]
        # @param if_unlistable [Symbol] :skip_names passes over a name that cannot be handed back. :skip also passes
        #   over what the OS does not show. :refuse passes over neither
        # @param max_entries [Integer, nil] how many entries the call may list in all
        # @param max_depth [Integer, nil] 1 lists the directory itself. nil is the whole tree
        # @yieldparam entry [Entry]
        # @return [void]
        def walk(path, if_unlistable:, max_entries:, max_depth:, &visit)
          limits = [max_entries || Float::INFINITY, max_depth || Float::INFINITY]
          walk = Lookup::Walk.new(path, if_unlistable, *limits, visit)
          names = Lookup.parse_path(path)
          Lookup.lookup(state, names, path, follow_leaf: true) do |dir, leaf|
            Lookup.descend(Lookup.open_leaf_dir(dir, leaf, path), names, 1, walk)
          end
          nil
        end

        # Creates the file. If one is there already, :replace swaps it atomically and :refuse raises.
        #
        # @param path [String]
        # @param data [String, Stream]
        # @param if_exists [Symbol]
        # @return [void]
        def write(path, data, if_exists:)
          replace = if_exists == :replace
          options = {follow_leaf: replace, make_parents: true, changes: true}
          Lookup.lookup(state, Lookup.parse_path(path), path, **options) do |dir, leaf|
            raise Error.new(replace ? :not_a_file : :exists, path) if leaf.nil?

            existing = Lookup.lstat_if_there(dir.at(leaf))
            raise Error.new(:exists, path) if existing && !replace
            raise Error.new(:not_a_file, path) if existing && !existing.file?

            mode = state.keep_permissions && existing ? existing.mode & 0o777 : FILE_MODE
            Lookup.public_send(replace ? :write_via_temp : :write_exclusive, dir, leaf, mode, data, path)
          end
          nil
        end

        # Removes a file or a link.
        #
        # @param path [String]
        # @return [void]
        def remove(path)
          Lookup.with_entry(state, path) do |dir, leaf|
            raise Error.new(:not_a_file, path) if File.lstat(dir.at(leaf)).directory?

            File.unlink(dir.at(leaf))
          end
          nil
        end

        # Removes what is at the path, with everything in it. Nothing there is no failure. Links are removed, not
        # entered. The root itself is refused, and so is a directory more than 128 levels down.
        #
        # @param path [String]
        # @return [void]
        def remove_tree(path)
          Lookup.with_entry(state, path) { |dir, leaf| Lookup.remove_entry(dir, leaf) }
          nil
        rescue Error => e
          raise unless e.code == :not_found
        end

        # Moves a file or directory. Refuses if the destination exists.
        #
        # @param from [String]
        # @param to [String]
        # @return [void]
        def rename(from, to)
          Lookup.with_entry(state, from) do |dir, leaf|
            File.lstat(dir.at(leaf))
            options = {follow_leaf: false, make_parents: true, changes: true}
            Lookup.lookup(state, Lookup.parse_path(to), to, **options) do |to_dir, to_leaf|
              raise Error.new(:exists, to) if to_leaf.nil? || Lookup.lstat_if_there(to_dir.at(to_leaf))

              File.rename(dir.at(leaf), to_dir.at(to_leaf))
            end
          end
          nil
        end

        # Writes a whole directory in this one, or nothing. One name, from anyone. Refuses if it exists at the start.
        # max_entries counts what the call creates, not what is handed in.
        #
        # @param name [String]
        # @param entries [Enumerable<TreeDir, TreeFile>]
        # @param max_entries [Integer, nil]
        # @param max_total_bytes [Integer, nil]
        # @return [OwnedRoot]
        def write_tree(name, entries, max_entries:, max_total_bytes:)
          entries_left = max_entries || Float::INFINITY
          count = -> { raise Error.new(:limit_exceeded, name) if (entries_left -= 1).negative? }
          budget = {bytes: max_total_bytes || Float::INFINITY}
          options = {follow_leaf: false, changes: true}
          # The parent stays open throughout, so that the last step and the removal after a failure reach the same
          # directory.
          floor = Lookup.lookup(state, [Lookup.parse_name(name)], name, **options) do |dir, leaf, names|
            raise Error.new(:exists, name) if Lookup.lstat_if_there(dir.at(leaf))

            temp = Lookup.temp_name
            Dir.mkdir(dir.at(temp), DIR_MODE)
            written = false
            begin
              staged = state.with(floor: [*names[0...-1], temp])
              below = {follow_leaf: false, make_parents: true, on_mkdir: count}
              entries.each do |entry|
                Lookup.lookup(staged, Lookup.parse_path(entry.path), entry.path, **below) do |to, at|
                  raise Error.new(:invalid_path, entry.path) if at.nil?
                  next Lookup.mkdir_if_missing(to.at(at), count) if entry.is_a?(TreeDir)

                  count.call
                  mode = entry.executable ? EXECUTABLE_MODE : FILE_MODE
                  Lookup.write_exclusive(to, at, mode, entry.content, entry.path, budget)
                end
              end
              File.rename(dir.at(temp), dir.at(leaf))
              written = true
            ensure
              Lookup.quietly { Lookup.remove_entry(dir, temp) } unless written
            end
            names
          end
          OwnedRoot.__send__(:new, state.with(floor: floor, keep_permissions: false))
        end

        # A narrower root at a directory in this one, created if it is missing. One name, from anyone, and never a path.
        #
        # @param name [String]
        # @return [Root]
        def ensure_root(name)
          names = [Lookup.parse_name(name)]
          floor =
            begin
              Lookup.lookup(state, names, name, follow_leaf: true) do |dir, leaf, found|
                Lookup.open_leaf_dir(dir, leaf, name).close
                found
              end
            rescue Error => e
              raise unless e.code == :not_found

              # The extra name is never touched: it makes the directory itself one of the parents to create.
              options = {follow_leaf: false, make_parents: true, changes: true}
              more = [*names, Lookup.temp_name]
              Lookup.lookup(state, more, name, **options) { |_dir, _leaf, found| found[0...-1] }
            end
          Root.__send__(:new, state.with(floor: floor))
        end

        # A new directory in this one. Refuses if anything is already there. One name, like ensure_root.
        #
        # @param name [String]
        # @return [OwnedRoot]
        def create_root(name)
          options = {follow_leaf: false, changes: true}
          floor = Lookup.lookup(state, [Lookup.parse_name(name)], name, **options) do |dir, leaf, names|
            Dir.mkdir(dir.at(leaf), DIR_MODE)
            names
          end
          OwnedRoot.__send__(:new, state.with(floor: floor, keep_permissions: false))
        end

        # The same root, refusing every change under these directories, by any path or link. Touches nothing.
        #
        # @param dirs [Array<TrustedPath>]
        # @return [Root]
        def with_read_only(dirs)
          Root.__send__(:new, state.with(read_only: state.read_only + dirs.map { Lookup.trusted(_1) }))
        end

        # Where something inside this root is on the host, for a process to be spawned on it. The process looks the path
        # up again, so what was checked here holds for this instant only.
        #
        # @param path [String]
        # @return [SubprocessPath]
        def path_for_subprocess(path)
          Lookup.lookup(state, Lookup.parse_path(path), path, follow_leaf: true) do |dir, leaf, names|
            File.lstat(dir.at(leaf || "."))
            SubprocessPath.__send__(:new, Lookup.utf8(File.join(File.realpath(state.top).b, *names.map(&:b))))
          end
        end

        private

        attr_reader :state

        def initialize(state)
          @state = state
        end
      end

      # A root this process created. Only such a root can delete itself.
      class OwnedRoot < Root
        # Removes the directory and everything in it.
        #
        # @return [void]
        def destroy
          *floor, name = state.floor
          Lookup.lookup(state.with(floor: floor), [name], "", follow_leaf: false, changes: true) do |dir|
            raise Error.new(:not_a_directory, "") unless File.lstat(dir.at(name)).directory?

            Lookup.remove_entry(dir, name)
          end
          nil
        rescue Error => e
          Lookup.absent(e)
        end
      end

      # Where something in a Root is on the host, for a process. Its name may come from anyone, so it is no TrustedPath.
      class SubprocessPath
        private_class_method :new

        # @return [String]
        attr_reader :value

        private

        def initialize(path)
          @value = path.freeze
        end
      end

      # A secret this program wrote, or nil if there is none. Refused if anyone else can read or write it.
      #
      # @param path [TrustedPath]
      # @return [String, nil] binary
      def self.read_secret_file(path) = Lookup.read_checked(Lookup.trusted(path), 0o077, "chmod 600")

      # A file that decides where secrets go, or nil if there is none. Refused if anyone else can change it.
      #
      # @param path [TrustedPath]
      # @return [String, nil] binary
      def self.read_config_file(path) = Lookup.read_checked(Lookup.trusted(path), 0o022, "chmod go-w")

      # No checks and no caps. For a file that someone else puts in place and rotates, such as a projected token.
      #
      # @param path [TrustedPath]
      # @return [String, nil] binary
      def self.read_unchecked_file(path)
        File.binread(Lookup.trusted(path))
      rescue SystemCallError => e
        Lookup.absent(Lookup.translate(e, path.value))
      end

      # Owner-only from the first instant, replaced atomically. Missing parents are owner-only. A link there is
      # replaced.
      #
      # @param path [TrustedPath]
      # @param data [String]
      # @return [void]
      def self.write_secret_file(path, data)
        shown = Lookup.trusted(path)
        parent = Root.ensure(TrustedPath.trust(File.dirname(shown)), replaced_files: :owner_only)
        names = [Lookup.utf8(File.basename(shown))]
        Lookup.lookup(parent.__send__(:state), names, shown, follow_leaf: false) do |dir, leaf|
          Lookup.write_via_temp(dir, leaf, FILE_MODE, data, shown)
          # So that the rename itself is on disk after a crash. Best effort: not every file system allows it.
          Lookup.quietly { File.open(dir.here, Lookup.flags(:read, follow_links: true), &:fsync) }
        end
        nil
      end

      # A file to send, read-only. The errors are Ruby's own. The caller closes it.
      #
      # @param path [TrustedPath]
      # @return [File] in binary mode
      def self.open_upload_file(path) = File.open(Lookup.trusted(path), "rb")

      # A response to save, written in place. A new file gets what the umask leaves of 0666. The errors are Ruby's own.
      #
      # @param path [TrustedPath]
      # @param data [Enumerable<String>]
      # @param if_exists [Symbol]
      # @return [void]
      def self.write_download_file(path, data, if_exists:)
        how = if_exists == :replace ? "wb" : "wbx"
        File.open(Lookup.trusted(path), how) { |file| data.each { file.write(_1) } }
        nil
      end

      # Where a trusted path leads, then where each link on the way sits. Missing names are kept as written.
      #
      # @param path [String]
      # @return [Array<String>] in bytes, as the OS gives them
      # @raise [Error]
      def self.resolve_trusted(path)
        Lookup.walk_trusted(path).first
      rescue SystemCallError => e
        raise Lookup.translate(e, path), cause: nil
      end

      # Whether a resolved host path is inside one of the directories. For the process module, so that both fold alike.
      #
      # @param dirs [Array<TrustedPath>]
      # @return [Proc] takes a resolved host path, returns a Boolean
      def self.inside_any(dirs)
        prefixes = dirs.map { Lookup.fold(Lookup.split_path(resolve_trusted(Lookup.trusted(_1)).first)) }
        ->(resolved) { prefixes.any? { Lookup.starts_with?(Lookup.fold(Lookup.split_path(resolved)), _1) } }
      end

      # One spelling for the names that some file system takes for one entry. Only for refusing: it folds too much.
      #
      # @param name [String]
      # @param windows [Boolean]
      # @return [String]
      def self.fold_name(name, windows)
        # Lower case alone keeps the long s, the dotless i and the final sigma apart, upper case alone the capital sharp
        # s.
        folded = Lookup.utf8(name).scrub.gsub(/[\u200c-\u200f\u202a-\u202e\u206a-\u206f\ufeff]/, "")
                       .unicode_normalize(:nfd).downcase.upcase.downcase
        windows ? folded.sub(/:.*\z/m, "").sub(/[. ]+\z/, "") : folded
      end

      # What the classes and methods above share. Nothing outside this module can name it.
      module Lookup
        module_function

        def fold(names) = names.map { SecureFS.fold_name(_1, WINDOWS) }

        # Why a name from untrusted input is refused, or nil.
        def name_problem(name, windows)
          shown = name.valid_encoding? && !UNPRINTABLE.match?(name)
          return "the name has a character that cannot be shown" unless shown
          # What a listing leaves out, no input can name. Or an archive could plant what nobody sees.
          return "the name is reserved for temporary files" if TEMP_NAME.match?(name)

          "Windows takes the name for another file or for a device" if windows && WINDOWS_ALIAS.match?(name)
        end

        def check_name(name, shown)
          why = name_problem(name, WINDOWS)
          raise Error.new(:invalid_path, shown, detail: why) if why
        end

        # A relative path, as a list of names. The empty list is the root itself.
        def parse_path(path)
          why = "the path is too long" if path.bytesize > MAX_PATH_BYTES
          why ||= "the path must be relative" if path.b.start_with?(SEPARATORS)
          raise Error.new(:invalid_path, path, detail: why) if why

          names = []
          split_path(path).each do |part|
            # Collapsed before lookup, as Pathname#cleanpath does: a/../b is b, whatever a is.
            if part != ".." then names << part
            elsif names.pop.nil? then raise Error.new(:escapes_root, path)
            end
          end
          raise Error.new(:invalid_path, path, detail: "the path is too long") if names.size > MAX_LEVELS

          names.each { check_name(_1, path) }
        end

        def parse_name(name)
          if name.empty? || name == "." || name == ".." || name.b.match?(SEPARATORS)
            raise Error.new(:invalid_path, name, detail: "one file name is expected")
          end

          utf8(name).tap { check_name(_1, name) }
        end

        def temp_name = ".secure-fs-tmp-#{SecureRandom.hex(8)}"

        def starts_with?(names, prefix) = names.first(prefix.size) == prefix

        # Split as bytes, and every name marked UTF-8 whatever the locale says, so that == compares bytes.
        def split_path(path) = path.b.split(SEPARATORS).reject { _1.empty? || _1 == "." }.map { utf8(_1) }

        def utf8(text) = text.b.force_encoding(Encoding::UTF_8)

        # The host path of an argument. Asked by class: a SubprocessPath has a reader of the same name.
        def trusted(path)
          raise ArgumentError, "a TrustedPath is expected" unless path.is_a?(TrustedPath)

          path.value
        end

        # What a root is: a trusted directory, and the real names from there down to the root. Nothing is held open.
        State = Data.define(:top, :floor, :keep_permissions, :read_only)

        # Looks names up one at a time below the root and hands over the open parent of the last one. Then that name:
        # nil for the root itself. Then the real names from the top, after every link was resolved.
        def lookup(state, names, shown, follow_leaf:, make_parents: false, changes: false, on_mkdir: nil)
          floor = state.floor.size
          guard = read_only_guard(state, shown) if changes && !state.read_only.empty?
          parts = state.floor + names
          links = 0
          steps = 0
          found = false
          until found
            begin
              i = 0
              link = nil
              dir = nil
              dir = open_top(state.top)
              while i < parts.size
                part = parts[i]
                raise Error.new(:escapes_root, shown) if (steps += 1) > MAX_STEPS
                break if part == ".."

                # Everything before position i is real by the time this runs, so the comparison is on real names.
                guard&.call(parts[0..i], dir.at(part), false)
                last = i == parts.size - 1 && i >= floor
                mkdir_if_missing(dir.at(part), on_mkdir) if make_parents && !last && i >= floor
                child = last ? (follow_leaf && read_link(dir.at(part))) : dir.open(part)
                break link = child if child.is_a?(String)

                if child
                  dir.close
                  dir = child
                end
                i += 1
              end
              if (found = i == parts.size)
                leaf = parts.last if parts.size > floor
                guard&.call(parts, dir.at(leaf || "."), true)
                result = yield(dir, leaf, parts)
              elsif link.nil?
                # Only a link's target has "..". What comes before it is real, so dropping one name is what the OS does.
                raise Error.new(:escapes_root, shown) if i <= floor

                parts.slice!(i - 1, 2)
              else
                why = "a link on the way has a target that is not valid UTF-8"
                raise Error.new(:invalid_path, shown, detail: why) unless utf8(link).valid_encoding?

                leaves = i < floor || (links += 1) > MAX_LINKS || link.b.start_with?(SEPARATORS)
                raise Error.new(:escapes_root, shown) if leaves

                parts[i, 1] = split_path(link).each { check_name(_1, shown) unless _1 == ".." }
              end
            rescue SystemCallError => e
              raise translate(e, shown), cause: nil unless e.is_a?(Errno::ENOTDIR) && (dir.nil? || i < floor)

              raise Error.new(:not_a_directory, "", detail: "the root is not a directory"), cause: nil
            ensure
              dir&.close
            end
          end
          result
        end

        def open_leaf_dir(dir, leaf, shown)
          # For the root itself a second handle, because the caller closes what it is given.
          child = dir.open(leaf || ".")
          raise Error.new(:escapes_root, shown) if child.is_a?(String)

          child
        end

        def open_top(path)
          @anchoring = LINUX && proc_answers? if @anchoring.nil?
          raise Errno::ENOTDIR unless File.stat(path).directory?
          return PlainDir.new(path.b) unless @anchoring

          AnchoredDir.new(File.open(path, flags(:read, follow_links: true)))
        end

        # Asked once, and on Linux only. Without a /proc that this process may read, names resolve by path. Any other
        # failure says nothing about /proc, so it is not remembered.
        def proc_answers?
          File.stat("/proc/self/fd")
          true
        rescue Errno::ENOENT, Errno::EACCES, Errno::EPERM
          false
        end

        # For this module's tests only: nil probes again, false forces the portable lookup.
        def set_anchoring_for_tests(value) = @anchoring = value

        # A directory reached during a lookup. Every operation on an entry goes through at(name). Linux: names resolve
        # against an open descriptor, so a swapped parent cannot redirect them.
        class AnchoredDir
          def initialize(file)
            @file = file
            return if file.stat.directory?

            file.close
            raise Errno::ENOTDIR
          end

          def here = "/proc/self/fd/#{@file.fileno}"

          # In bytes: deleting meets names that are not valid UTF-8.
          def at(name) = "#{here}/#{name.b}"

          # The child directory, or the link's target if the entry is a link.
          def open(name)
            stat = File.lstat(at(name))
            raise Errno::ENOTDIR unless stat.directory? || stat.symlink?

            AnchoredDir.new(File.open(at(name), Lookup.flags(:read)))
          rescue Errno::ELOOP
            Lookup.read_link(at(name)) || raise(Errno::ENOTDIR)
          end

          def close = @file.close
        end

        # Everywhere else: names resolve against a path whose components were each looked at.
        class PlainDir
          attr_reader :here

          def initialize(path)
            @here = path
          end

          def at(name) = "#{here}/#{name.b}"

          def open(name)
            stat = File.lstat(at(name))
            link = Lookup.read_link(at(name)) if stat.symlink?
            return link if link
            raise Errno::ENOTDIR unless stat.directory?

            PlainDir.new(at(name))
          end

          def close = nil
        end

        # nil: no link is there.
        def read_link(path)
          File.readlink(path)
        rescue Errno::EINVAL, Errno::ENOENT, Errno::ENOTDIR
          nil
        end

        # How to open. Ruby sets CLOEXEC by itself and has no DIRECTORY, so the caller checks that it got a directory.
        def flags(what, follow_links: false)
          how = what == :create ? File::WRONLY | File::CREAT | File::EXCL : File::RDONLY
          # Windows has no NOFOLLOW, and Ruby defines NONBLOCK as 1 there, which is WRONLY.
          return how if WINDOWS

          how |= File::NONBLOCK if what == :read
          follow_links ? how : how | File::NOFOLLOW
        end

        # What resolve_trusted returns, and each ".." on the way, as an entry of the directory it steps out of. Moving
        # that directory moves the path.
        def walk_trusted(path)
          links = []
          ups = []
          at = "/".b
          rest = split_path(path)
          steps = 0
          until rest.empty?
            raise Errno::ELOOP if (steps += 1) > MAX_STEPS

            name = rest.shift
            # A link's target can contain "..", and so can a path that is handed over as written.
            step = name == ".." ? File.dirname(at) : File.join(at, name.b)
            ups << "#{at}/.." if name == ".."
            target = name == ".." ? nil : read_link(step)
            next at = step if target.nil?
            raise Errno::ELOOP if links.push(step).size > MAX_TRUSTED_LINKS

            at = "/".b if target.start_with?("/")
            rest.unshift(*split_path(target))
          end
          [[at, *links], ups]
        end

        # Refuses an entry, with its names counted from the top, that is inside a read-only directory. whole: or that
        # contains one. Both sides are resolved first. Every link and every ".." that a read-only path goes through is
        # read-only too.
        def read_only_guard(state, shown)
          names = EntryNames.new
          top = names.of(walk_trusted(state.top).first.first)
          dirs = state.read_only.flat_map do |path|
            places, ups = walk_trusted(path)
            places.map { names.of(_1) } + ups.map { [*names.of(File.dirname(_1)), ".."] }
          end
          # What the names lead to so far, by their number. The lookup asks about each entry on the way in turn.
          real = [top]
          lambda do |parts, entry, whole|
            last = parts.size
            real[last] = names.enter(real[last - 1], parts.last, entry) if last.positive?
            target = real[last]
            inside = dirs.any? { starts_with?(target, _1) || (whole && starts_with?(_1, target)) }
            raise Error.new(:read_only, shown) if inside
          end
        rescue SystemCallError
          detail = "a read-only directory could not be resolved"
          raise Error.new(:read_only, shown, detail: detail), cause: nil
        end

        # Some disks give an entry a second name, such as the short names of a Windows disk on Linux. So an entry counts
        # under the names of the first path that led to it. Windows itself has no such names left: parse_path refuses
        # them.
        class EntryNames
          def initialize
            @known = {}
            @at = {}
          end

          def of(path)
            up = File.dirname(path)
            return Lookup.fold(Lookup.split_path(path)) if up == path

            @at[path] ||= enter(of(up), File.basename(path), path)
          end

          def enter(parent, name, entry)
            names = parent + Lookup.fold([name])
            return names if WINDOWS

            stat = File.lstat(entry)
            @known[[stat.dev, stat.ino]] ||= names
          rescue Errno::ENOENT, Errno::ENOTDIR
            names
          end
        end

        def with_file(state, path)
          lookup(state, parse_path(path), path, follow_leaf: true) do |dir, leaf|
            raise Error.new(:not_a_file, path) if leaf.nil?

            File.open(dir.at(leaf), flags(:read)) do |file|
              file.binmode
              stat = file.stat
              raise Error.new(:not_a_file, path) unless stat.file?

              yield(file, stat.size)
            end
          end
        end

        # Reads to the end, not to the size stat reported: the file can grow in between.
        def read_capped(file, max_bytes, shown)
          data = String.new(encoding: Encoding::BINARY)
          while (chunk = file.read(64 * 1024))
            raise Error.new(:too_large, shown) if data.bytesize + chunk.bytesize > max_bytes

            data << chunk
          end
          data
        end

        def read_checked(shown, forbidden, fix)
          File.open(shown, flags(:read, follow_links: true)) do |file|
            file.binmode
            stat = file.stat
            raise Error.new(:not_a_file, shown) unless stat.file?

            uid = Process.euid
            # A container that runs as the root user and reads a bind-mounted home is common.
            owner_ok = uid.zero? || stat.uid == uid || stat.uid.zero?
            # Windows has neither uids nor these mode bits.
            unless WINDOWS || (owner_ok && stat.mode.nobits?(forbidden))
              found = "It belongs to uid #{stat.uid} with mode #{octal(stat.mode)}"
              owner = "It must belong to uid #{uid} or to the root user"
              wanted = "#{owner}, with none of the bits #{octal(forbidden)}"
              fix = "chown #{uid}" unless owner_ok
              raise Error.new(:insecure_permissions, shown, detail: "#{found}. #{wanted}. Fix: #{fix}")
            end
            read_capped(file, MAX_CHECKED_BYTES, shown)
          end
        rescue SystemCallError => e
          absent(translate(e, shown))
        end

        def octal(mode) = format("0%03o", mode & 0o777)

        def kind_of(stat)
          return :file if stat.file?
          return :dir if stat.directory?

          stat.symlink? ? :link : :other
        end

        def info_of(stat)
          mtime_ns, ctime_ns = [stat.mtime, stat.ctime].map { (_1.to_i * 1_000_000_000) + _1.nsec }
          {size: stat.size, mtime_ns: mtime_ns, ctime_ns: ctime_ns, executable: stat.mode.anybits?(0o100)}
        end

        Walk = Struct.new(:path, :if_unlistable, :entries_left, :max_depth, :visit)

        # false: the block said stop.
        def descend(dir, names, depth, walk)
          # An entry that was removed since it was listed is not a gap in the listing.
          gone = walk.if_unlistable == :skip ? SystemCallError : Errno::ENOENT
          listed = []
          begin
            # Name by name, so that a limit on entries also ends the listing.
            Dir.each_child(dir.here, encoding: LISTING) do |raw|
              name = utf8(raw)
              next if name.valid_encoding? && TEMP_NAME.match?(name)

              # Only names that the other methods would take back.
              if name_problem(name, WINDOWS)
                next unless walk.if_unlistable == :refuse

                detail = "the directory has a name that cannot be listed"
                raise Error.new(:invalid_path, walk.path, detail: detail)
              end
              raise Error.new(:limit_exceeded, walk.path) if (walk.entries_left -= 1).negative?

              listed << name
            end
          rescue gone
            # The portable lookup only finds out here that a directory cannot be opened.
            raise if depth == 1

            return true
          end
          # By bytes, which is also by code point.
          listed.sort.each do |name|
            stat = begin
              File.lstat(dir.at(name))
            rescue gone
              next
            end
            entry = Entry.new(path: [*names, name].join("/"), kind: kind_of(stat), **info_of(stat))
            verdict = walk.visit.call(entry)
            return false if verdict == :stop
            next if !stat.directory? || verdict == :skip || depth >= walk.max_depth
            raise Error.new(:invalid_path, walk.path) if depth > MAX_LEVELS

            child = begin
              dir.open(name)
            rescue gone
              next
            end
            return false unless child.is_a?(String) || descend(child, [*names, name], depth + 1, walk)
          end
          true
        ensure
          dir.close
        end

        def lstat_if_there(path)
          File.lstat(path)
        rescue Errno::ENOENT
          nil
        end

        def mkdir_if_missing(path, made)
          Dir.mkdir(path, DIR_MODE)
          made&.call
        rescue Errno::EEXIST
          nil
        end

        def write_via_temp(dir, leaf, mode, data, shown)
          temp = temp_name
          write_exclusive(dir, temp, mode, data, shown)
          begin
            File.rename(dir.at(temp), dir.at(leaf))
          rescue SystemCallError
            quietly { File.unlink(dir.at(temp)) }
            raise
          end
        end

        # common: what is left of a limit on all the files of a tree together.
        def write_exclusive(dir, name, mode, data, shown, common = nil)
          whole = data.is_a?(String)
          budget = common || {bytes: (whole ? nil : data.max_bytes) || Float::INFINITY}
          file = File.open(dir.at(name), flags(:create), FILE_MODE)
          written = false
          begin
            file.binmode
            # A chunk is in the file before the next one is asked for.
            file.sync = true
            # On the handle, and before any data is in the file. Without it the file stays owner-only.
            ignore_not_on_this_disk { file.chmod(mode) } unless mode == FILE_MODE
            (whole ? [data] : data.stream).each do |chunk|
              over = (budget[:bytes] -= chunk.bytesize).negative?
              raise Error.new(common ? :limit_exceeded : :too_large, shown) if over

              file.write(chunk)
            end
            # Not for an entry of a tree that is being staged: nothing syncs the rename that puts the tree in place.
            ignore_not_on_this_disk { file.fsync } unless common
            # Inside the begin: some network disks say only now that the data did not fit.
            file.close
            written = true
          ensure
            quietly { file.close }
            quietly { File.unlink(dir.at(name)) } unless written
          end
        end

        # For a call that removes or moves what is at the path. The root itself is refused.
        def with_entry(state, path)
          lookup(state, parse_path(path), path, follow_leaf: false, changes: true) do |dir, leaf|
            raise Error.new(:invalid_path, path) if leaf.nil?

            yield(dir, leaf)
          end
        end

        def remove_entry(dir, name, depth = 1)
          return File.unlink(dir.at(name)) unless File.lstat(dir.at(name)).directory?
          # Each level holds a directory open.
          raise Errno::ENAMETOOLONG if depth > MAX_LEVELS + 1

          child = dir.open(name)
          return File.unlink(dir.at(name)) if child.is_a?(String)

          begin
            Dir.children(child.here, encoding: LISTING).each do |entry|
              remove_entry(child, entry, depth + 1)
            rescue Errno::ENOENT
              # Or remove_tree would take an entry that someone else removed first for a missing tree, and leave the
              # rest.
              nil
            end
          ensure
            child.close
          end
          Dir.rmdir(dir.at(name))
        end

        # The text of a SystemCallError has host paths in it, so they are translated.
        def translate(error, shown)
          code = ERRNO_CODES[error.class]
          return Error.new(code, shown) if code

          Error.new(:io, shown, errno: error.class.name[/\AErrno::(.+)/, 1] || "UNKNOWN")
        end

        ERRNO_CODES = {
          Errno::ENOENT => :not_found,
          Errno::EEXIST => :exists,
          Errno::EISDIR => :not_a_file,
          Errno::ENOTDIR => :not_a_directory,
          Errno::ENAMETOOLONG => :invalid_path
        }.freeze

        # A file that is not there, also because its parent is a file, is an ordinary answer. Every other refusal
        # raises. So does a root that is itself no directory, which is the path "". Or a caller would take the root for
        # gone.
        def absent(error)
          below_a_file = error.code == :not_a_directory && !error.path.empty?
          raise error, cause: nil unless error.code == :not_found || below_a_file
        end

        def quietly
          yield
        rescue SystemCallError
          nil
        end

        def ignore_not_on_this_disk
          yield
        rescue *NOT_ON_THIS_DISK
          nil
        end

        # From a step that some disks cannot do at all, such as network and FUSE mounts.
        NOT_ON_THIS_DISK = [Errno::EINVAL, Errno::ENOTSUP, Errno::EOPNOTSUPP, Errno::ENOSYS].freeze
      end

      FILE_MODE = 0o600
      EXECUTABLE_MODE = 0o700 # write_tree entries only
      DIR_MODE = 0o700
      MAX_LINKS = 8 # links followed in one lookup
      # names looked at in one lookup. A link, and each ".." in its target, starts again from the top
      MAX_STEPS = 8192
      MAX_PATH_BYTES = 4096 # the OS limit for a path. The anchored lookup never hands the OS the whole path
      # names in a path. walk and remove_tree go one level deeper, for write_tree's temporary directory
      MAX_LEVELS = 128
      MAX_TRUSTED_LINKS = 40 # the kernel's limit, for a path the OS would resolve itself
      MAX_CHECKED_BYTES = 1024 * 1024 # read_secret_file and read_config_file
      TEMP_NAME = /\A\.secure-fs-tmp-[0-9a-f]{16}\z/
      WINDOWS = RbConfig::CONFIG["host_os"].match?(/mswin|mingw|cygwin/)
      SEPARATORS = WINDOWS ? %r{[\\/]} : %r{/}
      # To list a directory. Windows converts bytes to the ANSI code page, which turns some names into a path.
      LISTING = WINDOWS ? Encoding::UTF_8 : Encoding::BINARY
      # A trailing dot or space, a colon, a short name, a device with or without an extension.
      WINDOWS_ALIAS = /[. ]\z|:|~[0-9]|\A(?:con|prn|aux|nul|(?:com|lpt)[1-9¹²³]|con(?:in|out)\$) *(?:\.|\z)/i
      # C0, DEL, C1, the line separators and the characters that reorder text.
      UNPRINTABLE = /[\u0000-\u001f\u007f-\u009f\u061c\u200e\u200f\u2028-\u202e\u2066-\u2069]/
      LINUX = RbConfig::CONFIG["host_os"].include?("linux")
      private_constant :Lookup, :FILE_MODE, :EXECUTABLE_MODE, :DIR_MODE, :MAX_LINKS, :MAX_STEPS
      private_constant :MAX_PATH_BYTES, :MAX_LEVELS, :MAX_TRUSTED_LINKS, :MAX_CHECKED_BYTES, :TEMP_NAME
      private_constant :SEPARATORS, :LISTING, :WINDOWS_ALIAS, :UNPRINTABLE
    end
  end
end
