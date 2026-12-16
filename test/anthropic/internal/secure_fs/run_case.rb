# frozen_string_literal: true

require "json"
require "tmpdir"
require "fileutils"

# Runs one case of cases.json. The test that includes it makes @base, a new and empty directory, and removes it with
# dispose.
module SecureFSRunCase
  SFS = Anthropic::Internal::SecureFS
  LOOKUP = SFS.const_get(:Lookup)
  TEMP_NAME = /\A\.secure-fs-tmp-[0-9a-f]{16}\z/

  def show(value) = value.inspect.then { _1.size > 300 ? "#{_1[0, 300]}..." : _1 }

  def same(got, want, what) = assert(got == want, -> { "#{what}: expected #{show(want)}, got #{show(got)}" })

  def content?(spec) = spec.key?("text") || spec.key?("hex")

  def bytes_of(spec) = (spec["hex"] ? [spec["hex"]].pack("H*") : spec["text"].to_s.b) * (spec["times"] || 1)

  def mode_of(stat) = (stat.mode & 0o7777).to_s(8)

  def symbol(text) = text.tr("-", "_").to_sym

  def raw_bytes(raw) = raw.b.gsub(/%(..)/n) { ::Regexp.last_match(1).hex.chr }

  def kind_at(path)
    stat = File.lstat(path)
    return "file" if stat.file?
    return "dir" if stat.directory?

    stat.symlink? ? "link" : "other"
  rescue Errno::ENOENT, Errno::ENOTDIR
    "missing"
  end

  # Every entry at and below a path: its name, then its kind, mode, and content or link target.
  def snapshot(at, shown = ".", out = [])
    case kind_at(at)
    when "missing" then out << [shown, "missing"]
    when "link" then out << [shown, "link #{File.readlink(at)}"]
    when "file" then out << [shown, "file #{mode_of(File.lstat(at))} #{File.binread(at).unpack1('H*')}"]
    when "other" then out << [shown, "other #{mode_of(File.lstat(at))}"]
    else
      out << [shown, "dir #{mode_of(File.lstat(at))}"]
      Dir.children(at, encoding: "BINARY").sort.each { snapshot("#{at.b}/#{_1}", "#{shown.b}/#{_1}", out) }
    end
    out
  end

  def at(relative) = "#{@base}/#{relative}"

  def make(entry)
    at = at(entry["path"] || raw_bytes(entry.fetch("rawPath")))
    FileUtils.mkdir_p(File.dirname(at), mode: 0o755)
    @planted << "./#{entry['path']}".b if entry.key?("path") && TEMP_NAME.match?(File.basename(entry["path"]))
    case entry.fetch("kind")
    when "link" then return File.symlink(entry.fetch("target"), at)
    when "hard-link" then return File.link(at(entry.fetch("target")), at)
    when "dir" then FileUtils.mkdir_p(at)
    when "file" then File.binwrite(at, bytes_of(entry))
    when "fifo" then File.mkfifo(at)
    else raise "unknown kind #{entry}"
    end
    File.chmod((entry["mode"] || (entry["kind"] == "dir" ? "755" : "644")).to_i(8), at)
  end

  def host(step)
    case step.fetch("host")
    when "add" then step.fetch("entries").each { make(_1) }
    when "remove" then FileUtils.rm_r(at(step.fetch("path")))
    when "rename" then File.rename(at(step.fetch("from")), at(step.fetch("to")))
    when "chmod" then File.chmod(step.fetch("mode").to_i(8), at(step.fetch("path")))
    when "umask" then File.umask(step.fetch("mode").to_i(8))
    when "set-env" then ENV[step.fetch("name")] = step.fetch("value")
    when "unset-env" then ENV.delete(step.fetch("name"))
    else raise "unknown host step #{step}"
    end
  end

  # What the runner's own code does in the middle of a call.
  def during(steps)
    (steps || []).each { |step| step.key?("host") ? host(step) : step.fetch("check").each { check(_1) } }
  end

  def check(assertion)
    path, is = assertion.fetch_values("path", "is")
    return same(snapshot(at(path)), @before.fetch(path), "#{path} is unchanged") if is == "unchanged"

    same(kind_at(at(path)), is, "#{path} is #{is}")
    same(mode_of(File.lstat(at(path))), assertion["mode"], "mode of #{path}") if assertion["mode"]
    same(File.binread(at(path)), bytes_of(assertion), "content of #{path}") if content?(assertion)
    names = assertion["names"]
    same(Dir.children(at(path), encoding: "BINARY").sort, names.map(&:b), "names in #{path}") if names
    same(File.readlink(at(path)), assertion["target"], "target of #{path}") if assertion["target"]
  end

  def dispose
    FileUtils.rm_r(@base)
  rescue StandardError, SystemStackError
    # A case can leave a directory with mode 0, and a broken module a tree too deep for rm_r's recursion.
    system("chmod", "-R", "u+rwx", @base)
    system("rm", "-rf", @base)
  end

  def trusted(spec)
    at =
      if spec.key?("trust") then SFS::TrustedPath.trust(spec["trust"])
      elsif spec.key?("fromEnv") then SFS::TrustedPath.from_env(spec["fromEnv"])
      elsif spec["home"] then SFS::TrustedPath.home
      else
        raise "unknown trusted path #{spec}"
      end
    (spec.fetch("child", []) + spec.fetch("rawChild", []).map { raw_bytes(_1) }).reduce(at) { _1.child(_2) }
  end

  # Makes the call a step describes.
  def call(step, root)
    path = step.key?("rawPath") ? raw_bytes(step["rawPath"]) : step["path"]
    kind = symbol(step["replacedFiles"] || "")
    case step.fetch("call")
    when "trusted-path" then trusted(step["trusted"])
    when "root-at" then SFS::Root.at(trusted(step["dir"]), replaced_files: kind)
    when "root-ensure" then SFS::Root.ensure(trusted(step["dir"]), replaced_files: kind)
    when "locate"
      found, rest = SFS::Root.locate(step["dirs"].map { trusted(_1) }, path, replaced_files: kind)
      @roots[step["as"]] = found if step.key?("as")
      rest
    when "read-secret-file" then SFS.read_secret_file(trusted(step["file"]))
    when "read-config-file" then SFS.read_config_file(trusted(step["file"]))
    when "read-unchecked-file" then SFS.read_unchecked_file(trusted(step["file"]))
    when "write-secret-file" then SFS.write_secret_file(trusted(step["file"]), bytes_of(step))
    when "open-upload-file"
      SFS.open_upload_file(trusted(step["file"])).then { [_1.read, _1.close].first }
    when "write-download-file"
      SFS.write_download_file(trusted(step["file"]), [bytes_of(step)], if_exists: symbol(step["ifExists"]))
    when "read" then root.read(path, max_bytes: step["maxBytes"])
    when "read-stream"
      root.read_stream(path) do |size, chunks|
        {size: size, bytes: step["readChunks"] == false ? "" : chunks.to_a.join}
      end
    when "stat" then root.stat(path)
    when "walk"
      entries = []
      limits = {max_entries: step["maxEntries"], max_depth: step["maxDepth"]}
      root.walk(path, if_unlistable: symbol(step["ifUnlistable"]), **limits) do |entry|
        entries << entry
        during(step["during"]) if entry.path == step["duringAt"]
        next :stop if entry.path == step["stopAt"]

        :skip if step.fetch("skipAt", []).include?(entry.path)
      end
      entries
    when "write"
      stream = Enumerator.new do |out|
        step["chunks"].each { out << _1.b }
        during(step["during"])
      end
      data = step["chunks"] ? SFS::Stream.new(stream: stream, max_bytes: step["maxBytes"]) : bytes_of(step)
      root.write(path, data, if_exists: symbol(step["ifExists"]))
    when "remove" then root.remove(path)
    when "remove-tree" then root.remove_tree(path)
    when "rename" then root.rename(step["from"], step["to"])
    when "write-tree"
      entries = Enumerator.new do |out|
        step["entries"].each do |e|
          if e.key?("host") || e.key?("check") then during([e])
          elsif e["kind"] == "dir" then out << SFS::TreeDir.new(path: e["path"])
          else
            out << SFS::TreeFile.new(path: e["path"], executable: e["executable"], content: bytes_of(e))
          end
        end
      end
      root.write_tree(path, entries, max_entries: step["maxEntries"], max_total_bytes: step["maxTotalBytes"])
    when "ensure-root" then root.ensure_root(path)
    when "create-root" then root.create_root(path)
    when "with-read-only" then root.with_read_only(step["dirs"].map { trusted(_1) })
    when "path-for-subprocess" then root.path_for_subprocess(path).value
    when "inside-any" then SFS.inside_any(step["dirs"].map { trusted(_1) }).call(step["resolved"])
    when "name-accepted" then LOOKUP.name_problem(step["name"], step["windows"]).nil?
    when "same-name" then step.values_at("a", "b").map { SFS.fold_name(_1, step["windows"]) }.uniq.one?
    when "destroy" then root.destroy
    else raise "unknown call #{step}"
    end
  end

  def expect_info(got, want, what)
    same(got.size, want["size"], "size of #{what}") if want.key?("size")
    same(got.executable, want["executable"], "executable bit of #{what}") if want.key?("executable")
    return unless want.key?("sameTimesAs")

    stat = File.lstat(at(want["sameTimesAs"]))
    times = [stat.mtime, stat.ctime].map { (_1.to_i * 1_000_000_000) + _1.nsec }
    same([got.mtime_ns, got.ctime_ns], times, "times of #{what}")
  end

  def expect_value(step, got)
    want = step.fetch("expect")
    flunk("expected #{show(want)}, but it succeeded with #{show(got)}") if want["error"]
    return assert_nil(got, "absent") if want["absent"]

    flunk("expected #{show(want)}, got absent") if got.nil? && !want["ok"]
    if want["ok"]
      assert_kind_of(SFS::TrustedPath, got) if step["call"] == "trusted-path"
    elsif want.key?("root")
      assert_kind_of(SFS::Root, got)
      same(got.respond_to?(:destroy) ? "owned" : "plain", want["root"], "kind of root")
    elsif want.key?("string") then same(got.b, want["string"].b, "string")
    elsif want.key?("boolean") then same(got, want["boolean"], "boolean")
    elsif want.key?("stat")
      same(got.kind.to_s, want["stat"]["kind"], "kind")
      expect_info(got, want["stat"], step["path"])
    elsif want.key?("entries")
      listed = got.map { [_1.kind.to_s, _1.path] }
      same(listed, want["entries"].map { _1.values_at("kind", "path") }, "entries")
      want["entries"].zip(got) { |entry, seen| expect_info(seen, entry, entry["path"]) }
    elsif content?(want) || want.key?("size")
      same(got[:size], want["size"], "reported size") if want.key?("size")
      same(step["call"] == "read-stream" ? got[:bytes] : got, bytes_of(want), "content") if content?(want)
    else
      raise "unknown expectation #{show(want)}"
    end
  end

  def expect_error(step, error)
    want = step.fetch("expect")
    same(error.code.to_s.tr("_", "-"), want["error"], error.message.gsub(@base, "<BASE>"))
    same(error.errno, want["errno"], "errno") if want.key?("errno")
    same(error.path, want["errorPath"], "path on the error") if want.key?("errorPath")
    refute_includes(error.full_message(highlight: false), @base) if step.key?("on")
    want.fetch("messageHas", []).each { assert_includes(error.message, _1) }
    want.fetch("messageLacks", []).each { refute_includes(error.message, _1) }
  end

  def open_descriptors = Dir.children("/proc/self/fd").size

  def run_step(step)
    return during([step]) unless step.key?("call")

    begin
      got = call(step, step.key?("on") ? @roots.fetch(step["on"]) : nil)
    rescue SFS::Error => e
      return expect_error(step, e)
    end
    expect_value(step, got)
    @roots[step["as"]] = got if step.key?("as") && got.is_a?(SFS::Root)
  end

  def run_case(the_case, fixtures)
    env = ENV.to_h
    @roots = {}
    # Temp names the case itself put there.
    @planted = []
    tree = the_case.fetch("fixtures").flat_map { fixtures.fetch(_1) } + the_case.fetch("tree", [])
    # No case changes anything outside its roots.
    after = the_case.fetch("after", []) + [{"path" => "outside", "is" => "unchanged"}]
    tree, steps, after = JSON.parse(JSON.generate([tree, the_case["steps"], after]).gsub("${BASE}", @base))
    tree.each { make(_1) }
    unchanged = (steps.flat_map { _1.fetch("check", []) } + after).select { _1["is"] == "unchanged" }
    @before = unchanged.to_h { [_1["path"], snapshot(at(_1["path"]))] }
    open_before = open_descriptors
    steps.each_with_index do |step, i|
      run_step(step)
    rescue Minitest::Assertion, StandardError => e
      flunk("step #{i + 1} #{show(the_case['steps'][i])} :: #{e.class}: #{e.message}")
    end
    after.each { check(_1) }
    same(open_descriptors, open_before, "open descriptors")
    temp_names = snapshot(@base).map(&:first).select { TEMP_NAME.match?(File.basename(_1)) }
    same(temp_names - @planted, [], "temp names left behind")
  ensure
    ENV.replace(env)
  end
end
