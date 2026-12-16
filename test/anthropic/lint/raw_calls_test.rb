# frozen_string_literal: true

require "json"
require "open3"

require_relative "../test_helper"

class Anthropic::Test::RawCallsTest < Minitest::Test
  FILE_SYSTEM_CALLS = <<~RUBY
    File.read("x") # banned
    ::File.open("x") # banned
    Dir["x"] # banned
    FileTest.exist?("x") # banned
    FileUtils.mkdir_p("x") # banned
    Tempfile.create("x") # banned
    Pathname.new("x").read # banned
    path = Pathname.new("x") # banned
    Pathname.glob("x") # banned
    Pathname("x") # banned
    IO.read("x") # banned
    open("x") # banned
    Kernel.open("x") # banned
    path.file? # banned
    path&.lstat # banned
    path.mkpath # banned
    test("e", "x") # banned

    File.basename("x")
    File.join("x", "y")
    File.expand_path("x")
    File::SEPARATOR
    Pathname.new("x")
    Pathname.new("x") if true
    IO.pipe
    IO.select([])
    IO.copy_stream(io, out)
    path.read
    stream.open
  RUBY

  PROCESS_CALLS = <<~RUBY
    system("x") # banned
    Kernel.system("x") # banned
    spawn("x") # banned
    exec("x") # banned
    fork { nil } # banned
    `x` # banned
    %x(x) # banned
    IO.popen("x") # banned
    ::IO.popen(["x"]) # banned
    Open3.capture2("x") # banned
    include Open3 # banned
    Process.spawn("x") # banned
    Process.kill(:TERM, 1) # banned
    Process&.kill(:TERM, 1) # banned
    Process.daemon # banned

    Process.pid
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
    IO.pipe
    client.exec("x")
    "`x`"
  RUBY

  {
    "SecureFS/RawFileSystem" => [FILE_SYSTEM_CALLS, "secure_fs"],
    "SecureProcess/RawProcess" => [PROCESS_CALLS, "secure_process"]
  }.each do |cop, (calls, own_file)|
    define_method(:"test_#{cop}_refuses_the_marked_lines_under_lib") do
      marked = calls.each_line.with_index(1).filter_map { |line, row| row if line.end_with?("# banned\n") }
      path = "lib/anthropic/example.rb"

      assert_equal(marked, offending_lines(cop, calls, path))
    end

    define_method(:"test_#{cop}_lets_off_the_module_itself") do
      path = "lib/anthropic/internal/#{own_file}.rb"

      assert_empty(offending_lines(cop, calls, path))
    end
  end

  private

  def offending_lines(cop, source, path)
    report, = Open3.capture2(*%w[rubocop --format json --only], cop, "--stdin", path, stdin_data: source)
    JSON.parse(report, symbolize_names: true) => {files: [{offenses:}]}
    offenses.map { _1.dig(:location, :line) }
  end
end
