# frozen_string_literal: true

require "json"
require "tmpdir"
require "fileutils"

# Runs the cases of cases.json. What the child got is read back from a file that it writes, because the module takes
# escape sequences and control characters out of output.
class SecureProcessCase
  S = Anthropic::Internal::SecureProcess
  LONG = 20 # ends a call that hangs, and measures nothing

  def initialize(tree)
    @base = File.realpath(Dir.mktmpdir("secure-process-"))
    @out = File.join(@base, "out")
    tree.each do |entry|
      if entry["dir"] then FileUtils.mkdir_p(File.join(@base, entry["dir"]))
      elsif entry["link"] then File.symlink(entry["to"], File.join(@base, entry["link"]))
      else
        mode = entry["executable"] ? 0o755 : 0o644
        File.write(File.join(@base, entry["file"]), "#!/bin/sh\n#{entry['script']}\n", perm: mode)
      end
    end
    @options = {cwd: trust(@base), timeout: LONG, max_bytes: 1 << 20, exits: {0 => :ok}}
    @sh = S::Programs.not_inside([]).at("/bin/sh")
    # Prints what the marker cases say.
    @shell = S::Session.start(@sh, S.args(""), env: S::Env::Exactly.new(vars: {}), cwd: trust(@base))
  end

  def close
    @shell.close
    FileUtils.rm_rf(@base)
  end

  # What the module did, and what the case expects.
  def run(area, the_case)
    based = JSON.parse(JSON.generate(the_case).gsub("${BASE}", @base))
    host = ENV.to_h
    ENV.replace(based["host"]) if based["host"]
    FileUtils.rm_f(@out)
    [__send__(area, based), based["refused"] ? "refused" : want(area, based)]
  ensure
    ENV.replace(host)
  end

  private

  def trust(path) = Anthropic::Internal::SecureFS::TrustedPath.trust(path)

  def want(area, the_case)
    case area
    when "args" then the_case["argv"]
    when "env" then the_case["sees"]
    when "programs" then the_case["answer"] || the_case["prints"]
    when "clean" then the_case.slice("text", "head")
    when "marker" then JSON.parse(filled(JSON.generate(the_case["answer"])))
    end
  end

  def refusal(error) = error.code == :invalid_argument ? "refused" : raise(error)

  def written = File.read(@out, encoding: "UTF-8").split("\0", -1)[0...-1]

  # The template comes from the table, so it is no literal, and is frozen here.
  def tag(template, values)
    S.args(template.freeze, *values.map { _1["value"] || _1["listAsValue"] || trust(_1["path"]) })
  end

  # Parts stand apart, with one space between them.
  def build(parts)
    tag(parts.map { _1["literal"] || "#{_1['attached']}{}" }.join(" "), parts.reject { _1.key?("literal") })
  end

  def args(the_case)
    dump = {"value" => 'out=$1; shift; for a; do printf "%s\0" "$a"; done > "$out"'}
    out = {"path" => @out}
    begin
      built =
        if the_case["parts"]
          build([{"literal" => "-c"}, dump, {"literal" => "sh"}, out, *the_case["parts"]])
        else
          tag("-c {} sh {} #{the_case['template'].join('{}')}", [dump, out, *the_case["values"]])
        end
    rescue S::Error => e
      return refusal(e)
    end
    S.run(@sh, built, **@options)
    written
  end

  def env(the_case)
    call = the_case["call"]
    # With no shell in between: a shell adds variables of its own.
    cp = S::Programs.not_inside([]).at("/usr/bin/cp")
    argv = S.args("/proc/self/environ {}", trust(@out))
    case call["kind"]
    when "run" then S.run(cp, argv, **@options)
    when "exactly" then in_session(cp, argv, S::Env::Exactly.new(vars: call["vars"]))
    else in_session(cp, argv, S::Env::HostWithout.new(names: call["names"], add: call["add"] || {}))
    end
    written.to_h { _1.split("=", 2) }
  rescue S::Error => e
    refusal(e)
  end

  def in_session(program, argv, env)
    session = S::Session.start(program, argv, env: env, cwd: trust(@base))
    session.exchange(max_bytes: 10, timeout: LONG) { "" }
  rescue S::Error => e
    # Or it ends before the exchange begins.
    raise unless [:unexpected_exit, :closed].include?(e.code)
  ensure
    session&.close
  end

  def programs(the_case)
    programs = S::Programs.not_inside((the_case["notInside"] || []).map { trust(_1) })
    # The names come from the table, so they are no literals, and are frozen here.
    program = the_case["find"] ? programs.find(the_case["find"].freeze) : programs.at(the_case["at"].freeze)
    return "none" if program.nil?

    S.run(program, build(the_case["parts"] || []), **@options).stdout
  rescue S::Error => e
    e.code == :cannot_start ? "cannot-start" : refusal(e)
  end

  def octal(hex) = [hex].pack("H*").bytes.map { format("\\%03o", _1) }.join

  def clean(the_case)
    argv = S.args("-c {}", "printf '#{octal(the_case['hex'])}'")
    result = S.run(@sh, argv, **@options, max_bytes: the_case["maxBytes"] || (1 << 20))
    result.is_a?(S::Truncated) ? {"head" => result.head} : {"text" => result.stdout}
  end

  def filled(text)
    text.gsub("{PREVIOUS}", @previous).gsub(/\{MARK(?::(\d+):(\d+))?\}/) do
      from, to = Regexp.last_match.captures
      @marker[(from || 0).to_i...(to || @marker.size).to_i]
    end
  end

  def marker(the_case)
    # The call before this one, so that there is a marker that no longer counts. It also takes in whatever followed the
    # marker's line in the case before.
    @shell.exchange(max_bytes: 10, timeout: LONG) { "echo #{@previous = _1}; echo #{_1} >&2\n" }
    answer = @shell.exchange(max_bytes: the_case["maxBytes"], timeout: LONG) do |marker|
      @marker = marker
      writes = {"stdout" => "", "stderr" => " >&2"}.flat_map do |stream, to|
        the_case[stream].map { "printf '#{_1.start_with?('{') ? filled(_1) : octal(_1)}'#{to}" }
      end
      "#{writes.join(the_case['pause'] ? '; /bin/sleep 0.02; ' : '; ')}\n"
    end
    got = answer.to_h.transform_keys { _1.to_s.sub("_head", "Head") }
    got.merge("truncated" => answer.is_a?(S::TruncatedExchange))
  end
end
