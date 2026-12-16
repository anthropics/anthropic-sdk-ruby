# frozen_string_literal: true

require "pathname"
require "rbs"
require "tmpdir"
require "yaml"

# Compares the public API in `sig`, the RBS signatures, with an older commit's. It lists a class, module, constant, method
# or ancestor that is gone, a constant with another value, an argument or block that no longer fits, and a method that
# returns nothing it could before. An enum's values are constants. It only parses `sig`, so it runs none of the older
# commit's code.
#
# It doesn't list what is under `Internal`, what `lib` has and `sig` doesn't, a result that can also be something new,
# or how a model that only appears in responses is built.
module DetectBreakingChanges
  ROOT = "Anthropic".delete_prefix("::")
  INTERNAL = "#{ROOT}::Internal"

  # The signatures in `sig` under `root`, with those of the libraries that the `manifest.yaml` there names. rbs doesn't
  # know some of these names, such as `net/http`, so those are skipped. Raises if the signatures don't load.
  class Signatures
    def initialize(root)
      loader = RBS::EnvironmentLoader.new
      loader.add(path: Pathname("#{root}/sig"))
      YAML.safe_load_file("#{root}/manifest.yaml").fetch("dependencies").each do |library|
        loader.add(library: library, version: nil) if loader.has_library?(library: library, version: nil)
      end
      @env = RBS::Environment.from_loader(loader).resolve_type_names
      @builder = RBS::DefinitionBuilder.new(env: @env)
      @resolver = RBS::Resolver::ConstantResolver.new(builder: @builder)
      @reached = {}
      @aliases = {}
      @env.class_decls.each_key do |name|
        next unless sdk_name?(full_name(name))

        @builder.build_instance(name)
        @builder.build_singleton(name)
      end
    end

    # [kind, full name] of each public class, module, alias and constant
    def names
      namespaces = [*@env.class_decls, *@env.class_alias_decls].map { |name, entry| [kind_of(entry), full_name(name)] }
      constants = @env.constant_decls.keys.map { ["Constant", full_name(_1)] }
      [*namespaces, *constants].select { |_, name| public_name?(name) }
    end

    # the value of a constant, if its type says it
    def value_of(name) = reach(name)&.type.then { _1.literal if _1.is_a?(RBS::Types::Literal) }

    # What a full name reaches through aliases and inherited constants: the real type name of a class or module, true
    # for any other constant, nil if the name is gone.
    def resolve(name) = reach(name)&.then { namespace_of(_1) || true }

    # the full name of the class that a full name reaches, or nil if the name is gone
    def class_named(name) = resolve(name).then { _1.is_a?(RBS::TypeName) ? full_name(_1) : (_1 && name) }

    # [mark, method, full name of the class or module that defines it] of each public method the SDK defines, inherited
    # ones too. The mark is `#` for an instance method and `.` for a singleton method.
    def public_methods_of(type_name)
      %w[# .].flat_map do |mark|
        definition_of(type_name, mark).methods.filter_map do |method, info|
          owner = full_name(info.defined_in)
          [mark, method, owner] if info.public? && sdk_name?(owner)
        end
      end
    end

    def public_method?(type_name, mark, method) = definition_of(type_name, mark).methods[method]&.public? || false

    def overloads_of(type_name, mark, method) = definition_of(type_name, mark).methods.fetch(method).method_types

    def class?(type_name) = @env.class_decls[type_name].is_a?(RBS::Environment::ClassEntry)

    def model?(type_name) = ancestors_of(type_name).any? { full_name(_1) == "#{INTERNAL}::Type::BaseModel" }

    # the full names of the models that a caller can pass to a method of a resource, alone or within another
    def sent_models
      @sent_models ||= begin
        resources = @env.class_decls.keys.select { full_name(_1).start_with?("#{ROOT}::Resources::") }
        todo = resources.flat_map { |type_name| public_methods_of(type_name).flat_map { |mark, method, _| passed_to(type_name, mark, method) } }
        found = Set.new
        while (name = todo.pop)
          type_name = resolve(name)
          next unless sdk_name?(name) && type_name.is_a?(RBS::TypeName) && model?(type_name) && found.add?(name)

          setters = public_methods_of(type_name).select { |_, method, _| method.end_with?("=") }
          todo.concat(setters.flat_map { |mark, method, _| passed_to(type_name, mark, method) })
        end
        found
      end
    end

    # the full names of the public SDK classes and modules that a class or module inherits from or includes
    def public_ancestors_of(type_name)
      ancestors_of(type_name).map { full_name(_1) }.select { public_name?(_1) } - [full_name(type_name)]
    end

    def ancestor?(type_name, name) = ancestors_of(type_name).include?(resolve(name))

    # The classes that a value of a type can have, each with the same for its type arguments. nil if it can have any. An
    # alias is followed, and a literal counts as its class.
    def classes_of(type)
      case type
      when RBS::Types::Union then merge(type.types.map { classes_of(_1) })
      when RBS::Types::Optional then merge([classes_of(type.type), {"NilClass" => []}])
      when RBS::Types::Literal then {type.literal.class.name => []}
      when RBS::Types::Bases::Bool then {"TrueClass" => [], "FalseClass" => []}
      when RBS::Types::Bases::Nil then {"NilClass" => []}
      when RBS::Types::Bases::Void then {}
      when RBS::Types::Record then {"Hash" => []}
      when RBS::Types::Tuple then {"Array" => []}
      when RBS::Types::ClassInstance
        {full_name(@env.normalize_module_name(type.name)) => type.args.map { classes_of(_1) }}
      when RBS::Types::Alias
        name = @env.normalize_type_name(type.name)
        @aliases.fetch(name) do
          @aliases[name] = nil # for an alias that names itself
          @aliases[name] = classes_of(@env.type_alias_decls.fetch(name).decl.type)
        end
      end
    end

    private

    def reach(name)
      @reached.fetch(name) do
        head, *rest = name.split("::").map(&:to_sym)
        @reached[name] = rest.reduce(@resolver.resolve(head, context: nil)) do |constant, segment|
          scope = constant && namespace_of(constant)
          scope && @resolver.resolve_child(scope, segment)
        end
      end
    end

    # the full names of the classes in the arguments of a method
    def passed_to(type_name, mark, method)
      overloads_of(type_name, mark, method).map(&:type).grep(RBS::Types::Function).flat_map do |function|
        function.each_param.flat_map { names_in(classes_of(_1.type)) }
      end
    end

    def names_in(classes) = (classes || {}).flat_map { |name, arguments| [name, *arguments.flat_map { names_in(_1) }] }

    def merge(types) = types.include?(nil) ? nil : types.reduce(:merge)

    def full_name(type_name) = type_name.to_s.delete_prefix("::")

    def sdk_name?(name) = name == ROOT || name.start_with?("#{ROOT}::")

    def public_name?(name) = sdk_name?(name) && name != INTERNAL && !name.start_with?("#{INTERNAL}::")

    def ancestors_of(type_name) = @builder.ancestor_builder.instance_ancestors(type_name).ancestors.map(&:name)

    def kind_of(entry)
      case entry
      when RBS::Environment::ClassEntry, RBS::Environment::ClassAliasEntry then "Class"
      else "Module"
      end
    end

    def namespace_of(constant)
      type = constant.type
      type.is_a?(RBS::Types::ClassSingleton) ? @env.normalize_module_name(type.name) : nil
    end

    def definition_of(type_name, mark)
      mark == "#" ? @builder.build_instance(type_name) : @builder.build_singleton(type_name)
    end
  end

  # Says what changed for the callers of a method.
  class Calls
    def initialize(old, new)
      @old = old
      @new = new
    end

    # nil if each call and result that an old overload describes still fits one of the new overloads
    def change(old_overloads, new_overloads)
      old_overloads.filter_map do |old|
        changes = new_overloads.map { |new| change_in_block(old.block, new.block) || change_between(old.type, new.type) }
        changes.first unless changes.include?(nil)
      end.first
    end

    private

    def change_between(old, new)
      return unless old.is_a?(RBS::Types::Function) && new.is_a?(RBS::Types::Function)

      change_in_arguments(old, new) || change_in_types(old, new) ||
        ("returns #{new.return_type}, not #{old.return_type}" if apart?(@old.classes_of(old.return_type), @new.classes_of(new.return_type)))
    end

    def change_in_block(old, new)
      return "now needs a block" if new&.required && !old&.required
      return unless old
      return "no longer takes a block" unless new

      change = [old.type, new.type].all?(RBS::Types::Function) &&
               old.type.required_positionals.zip(new.type.required_positionals).find do |before, now|
                 now.nil? || apart?(@old.classes_of(before.type), @new.classes_of(now.type))
               end
      "passes its block #{change.last&.type || 'fewer arguments'}, not #{change.first.type}" if change
    end

    def change_in_arguments(old, new)
      needed = new.required_keywords.keys - old.required_keywords.keys
      return "now needs #{needed.join(', ')}" if needed.any?

      gone = new.rest_keywords ? [] : keywords(old).keys - keywords(new).keys
      return "no longer takes #{gone.join(', ')}" if gone.any?
      return "no longer takes any keyword" if old.rest_keywords && !new.rest_keywords

      fits = new.required_positionals.size <= old.required_positionals.size &&
             (new.rest_positionals || (!old.rest_positionals && positionals(new).size >= positionals(old).size))
      "takes other positional arguments" unless fits
    end

    def change_in_types(old, new)
      named = keywords(old).filter_map { |name, argument| [name, argument, keywords(new)[name]] if keywords(new)[name] }
      before = [*positionals(old), *old.rest_positionals]
      placed = before.zip(positionals(new)).filter_map do |a, b|
        b ||= new.rest_positionals
        [b.name, a, b] if b
      end
      name, was, now = [*placed, *named].find { |_, a, b| !takes?(@new.classes_of(b.type), @old.classes_of(a.type)) }
      "takes #{name || 'an argument'} as #{now.type}, not #{was.type}" if now
    end

    def keywords(function) = {**function.required_keywords, **function.optional_keywords}

    def positionals(function) = [*function.required_positionals, *function.optional_positionals]

    # whether the new type takes every value of the old one
    def takes?(new, old)
      return true if new.nil? || old.nil?

      old.all? { |name, arguments| listed?(name) || same(name, new)&.zip(arguments)&.all? { |a, b| takes?(a, b) } }
    end

    # whether no value of the old type but nil is one of the new type
    def apart?(old, new)
      return false if new.nil? || old.nil? || (old.keys - ["NilClass"]).empty?

      old.except("NilClass").none? { |name, arguments| listed?(name) || same(name, new)&.zip(arguments)&.none? { |a, b| apart?(b, a) } }
    end

    # whether the class is gone, which is listed by itself
    def listed?(name) = name.start_with?("#{ROOT}::") && @new.class_named(name).nil?

    # the type arguments of the class among `classes` that a value of the old class `name` still fits
    def same(name, classes)
      now = @new.class_named(name) || name
      classes.find { |one, _| one == now || (one == "Float" && now == "Integer") || parent?(one, now) || acts_as?(one, name) }&.last
    end

    def parent?(one, name) = @new.resolve(name).then { _1.is_a?(RBS::TypeName) && @new.ancestor?(_1, one) }

    # whether a class of the SDK has every public method of an old one
    def acts_as?(one, name)
      now = @new.resolve(one)
      was = @old.resolve(name)
      return false unless [one, name].all? { _1.start_with?("#{ROOT}::") } && [now, was].all?(RBS::TypeName)

      @old.public_methods_of(was).all? { |mark, method, _| @new.public_method?(now, mark, method) }
    end
  end

  # [kind, name] of each part of the public API in `old` that `new` lacks, and of each method that changed for its callers.
  # A class or module that is gone is one entry, without what it declared.
  def self.changes(old, new)
    found = []
    gone = []
    calls = Calls.new(old, new)
    old.names.sort_by(&:last).each do |kind, name|
      next if gone.any? { name.start_with?("#{_1}::") }

      was = old.resolve(name)
      now = new.resolve(name)
      if now.nil? || (now == true && was != true)
        gone << name
        found << [kind, name]
      elsif was == true && old.value_of(name) && old.value_of(name) != new.value_of(name)
        found << ["Changed", "#{name} is #{new.value_of(name).inspect}, not #{old.value_of(name).inspect}"]
      elsif now != true && was != true
        found.concat(changes_in(name, old, was, new, now, calls))
      end
    end
    found.uniq.reject { |_, name| gone.any? { name.start_with?("#{_1}#", "#{_1}.") } }.sort_by(&:last)
  end

  def self.changes_in(name, old, was, new, now, calls)
    kept, lost = old.public_methods_of(was).partition { |mark, method, _| new.public_method?(now, mark, method) }
    ancestors = old.public_ancestors_of(was).reject { new.ancestor?(now, _1) }
    # `initialize` shows in `new`. What a class inherits is compared where it is defined, and how a model is built only
    # matters if a caller sends it.
    sent = !old.model?(was) || old.sent_models.include?(old.class_named(name))
    own = kept.select do |_, method, owner|
      next if owner != old.class_named(name) || method == :initialize

      method == :new ? sent && old.class?(was) : sent || !method.end_with?("=")
    end
    changed = own.filter_map do |mark, method, owner|
      change = calls.change(old.overloads_of(was, mark, method), new.overloads_of(now, mark, method))
      ["Changed", "#{owner}#{mark}#{method} #{change}"] if change
    end
    [
      # a method gone from the class that defined it is one entry, not one for each class that inherited it
      *lost.map { |mark, method, owner| ["Method", "#{lost_by?(owner, mark, method, old, new) ? owner : name}#{mark}#{method}"] },
      *changed,
      *ancestors.map { ["Ancestor", "#{name} no longer inherits from or includes #{_1}"] }
    ]
  end

  def self.lost_by?(owner, mark, method, old, new)
    was = old.resolve(owner)
    now = new.resolve(owner)
    return false unless was.is_a?(RBS::TypeName) && old.public_method?(was, mark, method)

    !now.is_a?(RBS::TypeName) || !new.public_method?(now, mark, method)
  end

  def self.signatures_at(commit)
    Dir.mktmpdir do |dir|
      system("git", "archive", "--output=#{dir}/old.tar", commit, "--", "sig", "manifest.yaml", exception: true)
      system("tar", "-xf", "#{dir}/old.tar", "-C", dir, exception: true)
      Signatures.new(dir).tap { raise("it declares no public names") if _1.names.empty? }
    end
  end

  def self.main(commit)
    Dir.chdir(File.expand_path("..", __dir__))
    old = begin
      signatures_at(commit)
    rescue StandardError => e
      abort("Couldn't read `sig` at #{commit}: #{e.message}\nNothing was compared. The fault is in that commit or in this check, not in your change.")
    end
    new = begin
      Signatures.new(".")
    rescue StandardError => e
      abort("`sig` doesn't load: #{e.message}\nNothing was compared. If you removed a name, also remove what still refers to it.")
    end
    found = changes(old, new)
    return if found.empty?

    puts("These parts of the public API in `sig` are gone or changed since #{commit}:", "")
    found.each { |kind, name| puts(kind.ljust(10) + name) }
    puts(
      "",
      "Restore each one, or keep it as a deprecated alias and declare the alias in `sig`. If you meant the break, ask a",
      "maintainer to accept it."
    )
    exit(1)
  end
end

DetectBreakingChanges.main(ARGV.fetch(0)) if $PROGRAM_NAME == __FILE__
