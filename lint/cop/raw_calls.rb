# frozen_string_literal: true

# A cop sees names and no types: it knows a call by the constant it is made on, or by the name of its method.
module RuboCop
  module Cop
    module SecureFS
      # File system access goes through `Internal::SecureFS`. `.rubocop.yml` lists the files that are let off.
      # It does not see a method that other objects have too, for example `path.read`, `path.open` or `path.delete`.
      class RawFileSystem < Base
        MSG = "Use `Internal::SecureFS` instead of `%<call>s`."

        # These work on the text of a path and never ask about an entry of the file system.
        TEXT_ONLY = [
          :absolute_path,
          :absolute_path?,
          :basename,
          :dirname,
          :expand_path,
          :extname,
          :fnmatch,
          :fnmatch?,
          :join,
          :split
        ].freeze
        # The methods of `IO` that take a path, but for `copy_stream`, which the library uses on open files.
        IO_BY_PATH = [:binread, :binwrite, :foreach, :read, :readlines, :sysopen, :write].freeze
        FROM_KERNEL = [:Pathname, :open, :test].freeze
        PATHS_AND_FILES_ONLY = [
          :binread,
          :binwrite,
          :directory?,
          :file?,
          :lstat,
          :mkpath,
          :readlink,
          :realdirpath,
          :realpath,
          :rmtree,
          :symlink?
        ].freeze

        def_node_matcher :top_level_constant, "(const {nil? cbase} $_)"

        def on_send(node)
          constant = node.receiver && top_level_constant(node.receiver)
          method = node.method_name
          return unless raw?(constant, method, node)

          add_offense(node, message: format(MSG, call: [constant, method].compact.join(".")))
        end
        alias_method :on_csend, :on_send

        private

        def raw?(constant, method, node)
          case constant
          when :Dir, :FileTest, :FileUtils, :Tempfile then true
          # A method may return a new `Pathname`, but not work with it.
          when :Pathname then method != :new || node.parent&.call_type? || node.parent&.assignment?
          when :File then !TEXT_ONLY.include?(method)
          when :IO then IO_BY_PATH.include?(method)
          when :Kernel then FROM_KERNEL.include?(method)
          else (node.receiver ? PATHS_AND_FILES_ONLY : FROM_KERNEL).include?(method)
          end
        end
      end
    end

    module SecureProcess
      # Processes are started and signaled through `Internal::SecureProcess`. `.rubocop.yml` lists the files that are
      # let off. `open("| command")` and `IO.read("| command")` are left to `SecureFS/RawFileSystem`.
      class RawProcess < Base
        MSG = "Use `Internal::SecureProcess` instead of `%<call>s`."

        FROM_KERNEL = [:exec, :fork, :spawn, :system].freeze
        # The methods of `Process` that start, replace or signal a process.
        OF_PROCESS = [:daemon, :exec, :fork, :kill, :spawn].freeze

        def_node_matcher :top_level_constant, "(const {nil? cbase} $_)"

        def on_send(node)
          constant = node.receiver && top_level_constant(node.receiver)
          method = node.method_name
          return unless raw?(constant, method, node)

          add_offense(node, message: format(MSG, call: [constant, method].compact.join(".")))
        end
        alias_method :on_csend, :on_send

        # The name and not the call: after `include Open3` a call has no constant in front of it.
        def on_const(node)
          constant = top_level_constant(node)
          add_offense(node, message: format(MSG, call: constant)) if constant == :Open3
        end

        # A command between backticks, or after `%x`.
        def on_xstr(node)
          add_offense(node, message: format(MSG, call: "%x()"))
        end

        private

        def raw?(constant, method, node)
          case constant
          when :Process then OF_PROCESS.include?(method)
          when :IO then method == :popen
          when :Kernel then FROM_KERNEL.include?(method)
          else node.receiver.nil? && FROM_KERNEL.include?(method)
          end
        end
      end
    end
  end
end
