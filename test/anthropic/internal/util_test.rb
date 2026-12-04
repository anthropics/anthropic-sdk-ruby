# frozen_string_literal: true

require "cgi"
require "tempfile"
require "tmpdir"

require_relative "../test_helper"

class Anthropic::Test::UtilDataHandlingTest < Minitest::Test
  def test_left_map
    assert_pattern do
      Anthropic::Internal::Util.deep_merge({a: 1}, nil) => nil
    end
  end

  def test_right_map
    assert_pattern do
      Anthropic::Internal::Util.deep_merge(nil, {a: 1}) => {a: 1}
    end
  end

  def test_disjoint_maps
    assert_pattern do
      Anthropic::Internal::Util.deep_merge({b: 2}, {a: 1}) => {a: 1, b: 2}
    end
  end

  def test_overlapping_maps
    assert_pattern do
      Anthropic::Internal::Util.deep_merge({b: 2, c: 3}, {a: 1, c: 4}) => {a: 1, b: 2, c: 4}
    end
  end

  def test_nested
    assert_pattern do
      Anthropic::Internal::Util.deep_merge({b: {b2: 1}}, {b: {b2: 2}}) => {b: {b2: 2}}
    end
  end

  def test_nested_left_map
    assert_pattern do
      Anthropic::Internal::Util.deep_merge({b: {b2: 1}}, {b: 6}) => {b: 6}
    end
  end

  def test_omission
    merged = Anthropic::Internal::Util.deep_merge(
      {b: {b2: 1, b3: {c: 4, d: 5}}},
      {b: {b2: 1, b3: {c: Anthropic::Internal::OMIT, d: 5}}}
    )

    assert_pattern do
      merged => {b: {b2: 1, b3: {d: 5}}}
    end
  end

  def test_concat
    merged = Anthropic::Internal::Util.deep_merge(
      {a: {b: [1, 2]}},
      {a: {b: [3, 4]}},
      concat: true
    )

    assert_pattern do
      merged => {a: {b: [1, 2, 3, 4]}}
    end
  end

  def test_concat_false
    merged = Anthropic::Internal::Util.deep_merge(
      {a: {b: [1, 2]}},
      {a: {b: [3, 4]}},
      concat: false
    )

    assert_pattern do
      merged => {a: {b: [3, 4]}}
    end
  end

  def test_dig
    assert_pattern do
      Anthropic::Internal::Util.dig(1, nil) => 1
      Anthropic::Internal::Util.dig({a: 1}, :b) => nil
      Anthropic::Internal::Util.dig({a: 1}, :a) => 1
      Anthropic::Internal::Util.dig({a: {b: 1}}, [:a, :b]) => 1

      Anthropic::Internal::Util.dig([], 1) => nil
      Anthropic::Internal::Util.dig([nil, [nil, 1]], [1, 1]) => 1
      Anthropic::Internal::Util.dig({a: [nil, 1]}, [:a, 1]) => 1
      Anthropic::Internal::Util.dig([], 1.0) => nil

      Anthropic::Internal::Util.dig(Object, 1) => nil
      Anthropic::Internal::Util.dig([], 1.0) { 2 } => 2
      Anthropic::Internal::Util.dig([], ->(_) { 2 }) => 2
      Anthropic::Internal::Util.dig([1], -> { _1 in [1] }) => true
    end
  end
end

class Anthropic::Test::UtilHeaderHandlingTest < Minitest::Test
  def test_later_hash_overwrites
    headers = Anthropic::Internal::Util.normalized_headers(
      {"x-api-key" => "first", "content-type" => "application/json"},
      {"x-api-key" => "second"}
    )

    assert_equal("second", headers["x-api-key"])
    assert_equal("application/json", headers["content-type"])
  end

  def test_anthropic_beta_accumulates
    headers = Anthropic::Internal::Util.normalized_headers(
      {"anthropic-beta" => "oauth-2025-04-20"},
      {"anthropic-beta" => ["managed-agents-2026-04-01"]},
      {"anthropic-beta" => "files-api-2025-04-14"}
    )

    sent = headers["anthropic-beta"].split(",").map(&:strip)
    assert_equal(%w[oauth-2025-04-20 managed-agents-2026-04-01 files-api-2025-04-14], sent)
  end

  def test_anthropic_beta_accumulates_case_insensitive
    headers = Anthropic::Internal::Util.normalized_headers(
      {"Anthropic-Beta" => "a"},
      {"anthropic-beta" => "b"}
    )

    assert_equal("a, b", headers["anthropic-beta"])
    refute(headers.key?("Anthropic-Beta"))
  end

  def test_array_values_comma_joined
    headers = Anthropic::Internal::Util.normalized_headers({"x-foo" => %w[a b c]})

    assert_equal("a, b, c", headers["x-foo"])
  end

  def test_nil_input_hashes_ignored
    headers = Anthropic::Internal::Util.normalized_headers(nil, {"x-foo" => "bar"}, nil)

    assert_equal({"x-foo" => "bar"}, headers)
  end
end

class Anthropic::Test::UtilQueryParamsTest < Minitest::Test
  def test_time_encodes_as_rfc3339
    encoded = Anthropic::Internal::Util.encode_query_params(
      {starting_at: Time.utc(2026, 7, 19), ending_at: Time.utc(2026, 7, 20, 12, 30, 5)}
    )

    assert_equal(
      {starting_at: "2026-07-19T00:00:00Z", ending_at: "2026-07-20T12:30:05Z"},
      encoded
    )
  end

  def test_time_array_encodes_as_rfc3339
    encoded = Anthropic::Internal::Util.encode_query_params({at: [Time.utc(2026, 7, 19), "x"]})

    assert_equal({"at[]" => ["2026-07-19T00:00:00Z", "x"]}, encoded)
  end

  def test_time_offset_is_preserved
    encoded = Anthropic::Internal::Util.encode_query_params(
      {starting_at: Time.new(2026, 7, 19, 9, 0, 0, "-07:00")}
    )

    assert_equal({starting_at: "2026-07-19T09:00:00-07:00"}, encoded)
  end

  def test_non_time_scalars_unchanged
    encoded = Anthropic::Internal::Util.encode_query_params(
      {limit: 20, page: "page_abc", flag: true, nested: {k: "v"}}
    )

    assert_equal({limit: "20", page: "page_abc", flag: "true", "nested[k]" => "v"}, encoded)
  end
end

class Anthropic::Test::UtilUriHandlingTest < Minitest::Test
  def test_decode_query
    cases = {
      nil => {},
      "" => {},
      "a=1" => {"a" => ["1"]},
      "a=1&a=2&b=3" => {"a" => %w[1 2], "b" => ["3"]},
      "e=" => {"e" => [""]},
      "q=hello+world" => {"q" => ["hello world"]},
      "q=a%2Fb" => {"q" => ["a/b"]},
      # URI.decode_www_form, not CGI.parse: a bare key is [""] rather than [],
      # `;` is data not a separator, empty `&` pairs are kept, and a non-UTF-8
      # percent-escape becomes U+FFFD.
      "a" => {"a" => [""]},
      "a&b=1" => {"a" => [""], "b" => ["1"]},
      "a=1;b=2" => {"a" => ["1;b=2"]},
      "a=1&&b=2" => {"a" => ["1"], "" => [""], "b" => ["2"]},
      "&a=1" => {"" => [""], "a" => ["1"]},
      "q=%E9" => {"q" => ["\uFFFD"]}
    }
    cases.each do |query, expected|
      assert_equal(expected, Anthropic::Internal::Util.decode_query(query))
    end
  end

  def test_interpolate_path
    cases = {
      ["cards/%1$s", "../secrets"] => "cards/..%2Fsecrets",
      ["cards/%1$s", "..."] => "cards/...",
      ["cards/%1$s", "a;b"] => "cards/a;b",
      ["cards/%1$s", "a;"] => "cards/a;",
      ["cards/%1$s", "...;x"] => "cards/...;x",
      ["cards/%1$s", "x;.."] => "cards/x;..",
      ["cards/%1$s", "%2e%2e"] => "cards/%252e%252e",
      ["cards/%1$s", 0] => "cards/0",
      ["cards/%1$s?beta=..", "x"] => "cards/x?beta=.."
    }
    cases.each do |path, expected|
      assert_equal(expected, Anthropic::Internal::Util.interpolate_path(path))
    end

    [
      ["cards/%1$s", "."],
      ["cards/%1$s", ".."],
      ["cards/%1$s", "..;x"],
      ["cards/%1$s", ".;x"],
      ["cards/%1$s", "..;"],
      ["cards/%1$s", "..;x;y"],
      ["cards/%1$s%2$s", ".", "."],
      ["cards/%1$s?beta=true", ".."],
      ["cards/%1$s", ""],
      ["cards/%1$s", ";x"],
      ["cards/%1$s", ";"],
      ["cards/%1$s", nil],
      ["cards/%1$s/items", ""],
      ["cards/%1$s%2$s", "", "x"]
    ].each do |path|
      assert_raises(ArgumentError) { Anthropic::Internal::Util.interpolate_path(path) }
    end
  end

  def test_parsing
    %w[
      http://example.com
      https://example.com/
      https://example.com:443/example?e1=e1&e2=e2&e=
    ].each do |url|
      parsed = Anthropic::Internal::Util.parse_uri(url)
      unparsed = Anthropic::Internal::Util.unparse_uri(parsed).to_s

      assert_equal(url, unparsed)
      assert_equal(parsed, Anthropic::Internal::Util.parse_uri(unparsed))
    end
  end

  def test_joining
    cases = [
      [
        "h://a.b/c?d=e",
        "h://nope/ignored",
        Anthropic::Internal::Util.parse_uri("h://a.b/c?d=e")
      ],
      [
        "h://a.b/c?d=e",
        "h://nope",
        {
          host: "a.b",
          path: "/c",
          query: {"d" => ["e"]}
        }
      ],
      [
        "h://a.b/c?d=e",
        "h://nope",
        {
          path: "h://a.b/c",
          query: {"d" => ["e"]}
        }
      ]
    ]

    cases.each do |expect, lhs, rhs|
      assert_equal(
        URI.parse(expect),
        Anthropic::Internal::Util.join_parsed_uri(
          Anthropic::Internal::Util.parse_uri(lhs),
          rhs
        )
      )
    end
  end

  def test_joining_queries
    base_url = "h://a.b/c?d=e"
    cases = {
      "c2" => "h://a.b/c/c2",
      "/c2?f=g" => "h://a.b/c2?f=g",
      "/c?f=g" => "h://a.b/c?d=e&f=g"
    }

    cases.each do |path, expected|
      assert_equal(
        URI.parse(expected),
        Anthropic::Internal::Util.join_parsed_uri(
          Anthropic::Internal::Util.parse_uri(base_url),
          {path: path}
        )
      )
    end
  end

  def test_encode_query
    cases = {
      {"a" => "b c"} => "a=b%20c",
      {"a" => "b+c"} => "a=b%2Bc",
      {"a" => "*~"} => "a=%2A~",
      {"a b" => ["é&", "c d"]} => "a%20b=%C3%A9%26&a%20b=c%20d"
    }

    cases.each do |query, expected|
      assert_equal(expected, Anthropic::Internal::Util.encode_query(query))
    end
  end

  def test_encoding_time_query_params
    cases = {
      {"utc" => Time.utc(2024, 1, 2, 3, 4, 5)} => {"utc" => "2024-01-02T03:04:05Z"},
      {"zoned" => Time.new(2024, 1, 2, 3, 4, 5, "+07:00")} => {"zoned" => "2024-01-02T03:04:05+07:00"},
      {"nested" => {"time" => Time.utc(2024, 1, 2, 3, 4, 5)}} => {"nested[time]" => "2024-01-02T03:04:05Z"}
    }

    cases.each do |query, expected|
      assert_equal(expected, Anthropic::Internal::Util.encode_query_params(query))
    end
  end
end

class Anthropic::Test::RegexMatchTest < Minitest::Test
  def test_json_content
    cases = {
      "application/json" => true,
      "application/jsonl" => false,
      "application/arbitrary+json" => true,
      "application/ARBITRARY+json" => true,
      "application/vnd.github.v3+json" => true,
      "application/vnd.api+json" => true
    }
    cases.each do |header, verdict|
      assert_pattern do
        Anthropic::Internal::Util::JSON_CONTENT.match?(header) => ^verdict
      end
    end
  end

  def test_jsonl_content
    cases = {
      "application/x-ndjson" => true,
      "application/x-ldjson" => true,
      "application/jsonl" => true,
      "application/x-jsonl" => true,
      "application/json" => false,
      "application/vnd.api+json" => false,
      "text/jsonl" => false,
      "text/plain; name=x.jsonl" => false
    }
    cases.each do |header, verdict|
      assert_pattern do
        Anthropic::Internal::Util::JSONL_CONTENT.match?(header) => ^verdict
      end
    end
  end
end

class Anthropic::Test::UtilFormDataEncodingTest < Minitest::Test
  class FakeCGI < CGI
    def initialize(headers, io)
      encoded = io.to_a
      @ctype = headers["content-type"]
      # rubocop:disable Lint/EmptyBlock
      @io = Anthropic::Internal::Util::ReadIOAdapter.new(encoded.to_enum) {}
      # rubocop:enable Lint/EmptyBlock
      @c_len = encoded.join.bytesize.to_s
      super()
    end

    def stdinput = @io

    def env_table
      {
        "REQUEST_METHOD" => "POST",
        "CONTENT_TYPE" => @ctype,
        "CONTENT_LENGTH" => @c_len
      }
    end
  end

  def test_encoding_length
    headers, = Anthropic::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      Pathname(__FILE__)
    )
    assert_pattern do
      headers.fetch("content-type") => /boundary=(.+)$/
    end
    field, = Regexp.last_match.captures
    assert(field.length < 70 - 6)
  end

  def test_file_encode
    file = Pathname(__FILE__)
    fileinput = Anthropic::Internal::Type::Converter.dump(Anthropic::Internal::Type::FileInput, "abc")
    headers = {"content-type" => "multipart/form-data"}
    cases = {
      "abc" => ["", "abc"],
      StringIO.new("abc") => ["", "abc"],
      fileinput => ["", "abc"],
      Anthropic::FilePart.new(StringIO.new("abc")) => ["", "abc"],
      file => [file.basename.to_path, /^class Anthropic/],
      # multipart filenames are quoted-strings: spaces stay literal (not %20)...
      Anthropic::FilePart.new(file, filename: "d o g") => ["d o g", /^class Anthropic/],
      # ...and an explicit path-qualified name survives intact (Skills API needs
      # `<dir>/SKILL.md`); it is neither basenamed nor percent-encoded to `%2F`.
      Anthropic::FilePart.new(
        file,
        filename: "my-skill/SKILL.md"
      ) => ["my-skill/SKILL.md", /^class Anthropic/]
    }
    cases.each do |body, testcase|
      filename, val = testcase
      encoded = Anthropic::Internal::Util.encode_content(headers, body)
      cgi = FakeCGI.new(*encoded)
      io = cgi[""]
      assert_pattern do
        io.original_filename => ^filename
        io.read => ^val
      end
    end
  end

  def test_multipart_filename_quoting
    # A multipart `filename=` is an RFC 7578 / 6266 quoted-string: path-qualified
    # names survive, `"` and `\` are backslash-escaped, and CR/LF are dropped so a
    # crafted filename cannot inject extra multipart/MIME headers.
    file = Anthropic::FilePart.new(StringIO.new("x"), filename: "a/b \"x\"\r\nEvil: 1.md")
    _headers, stream = Anthropic::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {"f" => [file]}
    )
    body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

    assert_includes(body, %q(filename="a/b \"x\"Evil: 1.md"))
    refute_includes(body, "\r\nEvil:")
  end

  def test_multipart_content_type_from_filename
    Dir.mktmpdir do |dir|
      pdf = Pathname(dir).join("report.pdf").tap { _1.write("%PDF-1.7") }
      inferred = {
        "notes.TXT" => "text/plain",
        "photo.JPG" => "image/jpeg",
        "photo.jpeg" => "image/jpeg",
        "chart.png" => "image/png",
        "animation.gif" => "image/gif",
        "picture.webp" => "image/webp"
      }.to_h { [Anthropic::FilePart.new(StringIO.new("x"), filename: _1), [_2]] }
      cases = {
        **inferred,
        pdf => ["application/pdf"],
        pdf.open => ["application/pdf"],
        Anthropic::FilePart.new(pdf, filename: "chart.png") => ["image/png"],
        [pdf, Anthropic::FilePart.new(StringIO.new("x"), filename: "my-skill/SKILL.md")] => ["application/pdf", "application/octet-stream"],
        Anthropic::FilePart.new(pdf, content_type: "application/x-custom") => ["application/x-custom"],
        StringIO.new("x") => ["application/octet-stream"]
      }
      cases.each do |file, content_types|
        _headers, stream = Anthropic::Internal::Util.encode_content({"content-type" => "multipart/form-data"}, {"file" => file})
        body = stream.to_a.join

        assert_equal(content_types, body.scan(/^Content-Type: (.+)\r$/).flatten)
      ensure
        file.close if file.is_a?(File)
      end
    end
  end

  def test_multipart_content_type_from_an_unusual_filename
    {
      "re\0port.pdf" => "application/pdf",
      "assets.pdf/" => "application/octet-stream",
      "report.pdf\r\n" => "application/pdf",
      "my-skill/.png" => "application/octet-stream"
    }.each do |filename, content_type|
      file = Anthropic::FilePart.new(StringIO.new("x"), filename: filename)
      _headers, stream = Anthropic::Internal::Util.encode_content({"content-type" => "multipart/form-data"}, {"file" => file})

      assert_equal([content_type], stream.to_a.join.scan(/^Content-Type: (.+)\r$/).flatten, filename.inspect)
    end
  end

  def test_multipart_content_types_cover_the_image_sources
    image_types = [Anthropic::Base64ImageSource::MediaType, Anthropic::Beta::BetaBase64ImageSource::MediaType].flat_map(&:values).map(&:to_s)

    assert_empty(image_types - Anthropic::Internal::Util::MULTIPART_CONTENT_TYPE_BY_FILE_EXTENSION.values)
  end

  def test_hash_encode
    headers = {"content-type" => "multipart/form-data"}
    cases = {
      {a: 2, b: 3} => {"a" => "2", "b" => "3"},
      {a: 2, b: nil} => {"a" => "2", "b" => "null"},
      {a: 2, b: [1, 2, 3]} => {"a" => "2", "b[]" => "1"},
      {strio: StringIO.new("a")} => {"strio" => "a"},
      {strio: Anthropic::FilePart.new("a")} => {"strio" => "a"},
      {
        text: "héllo",
        file: Anthropic::FilePart.new(StringIO.new("\xFF\xFE".b), filename: "data.bin")
      } => {
        "text" => "héllo",
        "file" => -> { _1.b == "\xFF\xFE".b }
      },
      {pathname: Pathname(__FILE__)} => {"pathname" => -> { _1.read in /^class Anthropic/ }},
      {pathname: Anthropic::FilePart.new(Pathname(__FILE__))} => {"pathname" => -> { _1.read in /^class Anthropic/ }}
    }
    cases.each do |body, testcase|
      encoded = Anthropic::Internal::Util.encode_content(headers, body)
      cgi = FakeCGI.new(*encoded)
      testcase.each do |key, val|
        assert_pattern do
          parsed =
            case (p = cgi[key])
            in StringIO
              p.read
            else
              p
            end
          parsed => ^val
        end
      end
    end
  end
end

class Anthropic::Test::UtilMultipartResendTest < Minitest::Test
  class TrackedPathname < Pathname
    def opened = (@opened ||= [])

    def open(...)
      super.tap { opened << _1 }
    end
  end

  def encode(body)
    Anthropic::Internal::Util.encode_content({"content-type" => "multipart/form-data"}, body)
  end

  # rubocop:disable Lint/EmptyBlock
  def adapter(body) = Anthropic::Internal::Util::ReadIOAdapter.new(body) {}
  # rubocop:enable Lint/EmptyBlock

  # Sends `body` once the way the SDK sends each attempt: through a new `ReadIOAdapter`, read in chunks, then closed.
  def send_once(body)
    out = StringIO.new(String.new)
    io = adapter(body)
    IO.copy_stream(io, out)
    io.close
    out.string
  end

  def test_each_attempt_sends_the_whole_body_and_closes_its_files
    file = TrackedPathname.new(__FILE__)
    _, body = encode({a: file, b: Anthropic::FilePart.new(file, filename: "b.rb")})

    first = send_once(body)
    second = send_once(body)

    assert_equal(first, second)
    assert_equal(2, first.scan(File.binread(__FILE__)).length)
    assert_equal(4, file.opened.length)
    assert(file.opened.all?(&:closed?))
  end

  def test_closing_a_partly_read_attempt_closes_its_file
    file = TrackedPathname.new(__FILE__)
    _, body = encode({a: file})
    whole = send_once(body)
    file.opened.clear

    io = adapter(body)
    io.read(whole.index(File.binread(__FILE__)) + 10)
    assert_equal(1, file.opened.length)
    refute(file.opened.first.closed?)

    io.close
    assert(file.opened.first.closed?)

    assert_equal(whole, send_once(body))
    assert_equal(2, file.opened.length)
    assert(file.opened.all?(&:closed?))
  end

  def test_a_body_holding_an_io_is_read_once
    file = TrackedPathname.new(__FILE__)
    File.open(__FILE__, binmode: true) do |io|
      _, body = encode({a: io, b: file})

      assert_equal(2, send_once(body).scan(File.binread(__FILE__)).length)
      assert_equal("", send_once(body))
      refute(io.closed?)
    end
    assert_equal(1, file.opened.length)
    assert(file.opened.first.closed?)
  end
end

class Anthropic::Test::UtilIOAdapterTest < Minitest::Test
  def test_copy_read
    cases = {
      StringIO.new("abc") => "abc",
      Enumerator.new { _1 << "abc" } => "abc"
    }
    cases.each do |input, expected|
      io = StringIO.new
      # rubocop:disable Lint/EmptyBlock
      adapter = Anthropic::Internal::Util::ReadIOAdapter.new(input) {}
      # rubocop:enable Lint/EmptyBlock
      IO.copy_stream(adapter, io)
      assert_equal(expected, io.string)
    end
  end

  def test_read_returns_at_most_max_len_then_nil
    cases = {
      %w[abc def] => %w[abc def],
      %w[abcdef] => %w[abc def],
      %w[ab cd ef] => %w[abc def],
      %w[abcd] => %w[abc d]
    }
    cases.each do |chunks, expected|
      # rubocop:disable Lint/EmptyBlock
      adapter = Anthropic::Internal::Util::ReadIOAdapter.new(chunks.each) {}
      # rubocop:enable Lint/EmptyBlock
      assert_equal(expected, Array.new(expected.length) { adapter.read(3) })
      assert_nil(adapter.read(3))
    end
  end

  def test_read_into_a_buffer_clears_it_at_the_end
    [%w[abc def], %w[abc de]].each do |chunks|
      # rubocop:disable Lint/EmptyBlock
      adapter = Anthropic::Internal::Util::ReadIOAdapter.new(chunks.each) {}
      # rubocop:enable Lint/EmptyBlock
      buf = String.new
      assert_equal(chunks, Array.new(2) { adapter.read(3, buf).dup })
      assert_nil(adapter.read(3, buf))
      assert_equal("", buf)
    end
  end

  def test_read_the_rest_after_a_partial_read
    # rubocop:disable Lint/EmptyBlock
    adapter = Anthropic::Internal::Util::ReadIOAdapter.new(%w[abc def].each) {}
    # rubocop:enable Lint/EmptyBlock
    assert_equal("ab", adapter.read(2))
    assert_equal("cdef", adapter.read)
  end

  def test_copy_write
    cases = {
      StringIO.new => "",
      StringIO.new("abc") => "abc"
    }
    cases.each do |input, expected|
      enum = Anthropic::Internal::Util.writable_enum do |y|
        IO.copy_stream(input, y)
      end
      assert_equal(expected, enum.to_a.join)
    end
  end

  def test_write_mixed_encodings
    text = "héllo "
    bytes = "w\xF6rld".b
    enum = Anthropic::Internal::Util.writable_enum do |y|
      y << text
      y.write(bytes)
    end
    assert_equal(text.b + bytes, enum.to_a.join)
  end

  # Only a Ruby with bug #21131, such as 3.2.3, can catch a regression here.
  def test_copy_write_file_spanning_chunks
    data = Random.new(0).bytes(1 << 20)
    Tempfile.create("copy_write", binmode: true) do |file|
      file.write(data)
      file.rewind
      enum = Anthropic::Internal::Util.writable_enum do |y|
        IO.copy_stream(file, y)
      end
      copied = enum.to_a.join
      assert_equal(data.bytesize, copied.bytesize)
      assert(copied == data, "joined chunks differ from the file contents")
    end
  end
end

class Anthropic::Test::UtilFusedEnumTest < Minitest::Test
  def test_rewind_closing
    touched = false
    once = 0
    steps = 0
    enum = Enumerator.new do |y|
      next if touched

      10.times do
        steps = _1
        y << _1
      end
    ensure
      once = once.succ
    end

    fused = Anthropic::Internal::Util.fused_enum(enum, external: true) do
      touched = true
      loop { enum.next }
    end
    Anthropic::Internal::Util.close_fused!(fused)

    assert_equal(1, once)
    assert_equal(0, steps)
  end

  def test_thread_interrupts
    once = 0
    que = Queue.new
    enum = Enumerator.new do |y|
      10.times { y << _1 }
    ensure
      once = once.succ
    end

    fused_1 = Anthropic::Internal::Util.fused_enum(enum, external: true) { loop { enum.next } }
    fused_2 = Anthropic::Internal::Util.chain_fused(fused_1) { fused_1.each(&_1) }
    fused_3 = Anthropic::Internal::Util.chain_fused(fused_2) { fused_2.each(&_1) }

    th = ::Thread.new do
      fused_3.each do
        # signal once enumeration is under way: killed before that, `enum` never starts
        # and its `ensure` never runs
        que << "🐶"
        sleep(10)
      end
    ensure
      # unblocks the pop below if nothing was enumerated
      que.close
    end

    assert_equal("🐶", que.pop)
    th.kill.join
    assert_equal(1, once)
  end

  def test_closing
    arr = [1, 2, 3]
    once = 0
    fused = Anthropic::Internal::Util.fused_enum(arr.to_enum) do
      once = once.succ
    end

    enumerated_1 = fused.to_a
    assert_equal(arr, enumerated_1)
    assert_equal(1, once)

    enumerated_2 = fused.to_a
    assert_equal([], enumerated_2)
    assert_equal(1, once)
  end

  def test_rewind_chain
    once = 0
    fused = Anthropic::Internal::Util.fused_enum([1, 2, 3].to_enum) do
      once = once.succ
    end
      .lazy
      .map(&:succ)
      .filter(&:odd?)
    first = fused.next

    assert_equal(3, first)
    assert_equal(0, once)
    assert_raises(StopIteration) { fused.rewind.next }
    assert_equal(1, once)
  end

  def test_external_iteration
    iter = [1, 2, 3].to_enum
    first = iter.next
    fused = Anthropic::Internal::Util.fused_enum(iter, external: true)

    assert_equal(1, first)
    assert_equal([2, 3], fused.to_a)
  end

  def test_close_fused
    once = 0
    fused = Anthropic::Internal::Util.fused_enum([1, 2, 3].to_enum) do
      once = once.succ
    end

    Anthropic::Internal::Util.close_fused!(fused)

    assert_equal(1, once)
    assert_equal([], fused.to_a)
    assert_equal(1, once)
  end

  def test_closed_fused_extern_iteration
    taken = 0
    enum = [1, 2, 3].to_enum.lazy.map do
      taken = taken.succ
      _1
    end
    fused = Anthropic::Internal::Util.fused_enum(enum)
    first = fused.next

    assert_equal(1, first)
    Anthropic::Internal::Util.close_fused!(fused)
    assert_equal(1, taken)
  end

  def test_closed_fused_taken_count
    taken = 0
    enum = [1, 2, 3].to_enum.lazy.map do
      taken = taken.succ
      _1
    end
      .map(&:succ)
      .filter(&:odd?)
    fused = Anthropic::Internal::Util.fused_enum(enum)

    assert_equal(0, taken)
    Anthropic::Internal::Util.close_fused!(fused)
    assert_equal(0, taken)
  end

  def test_closed_fused_extern_iter_taken_count
    taken = 0
    enum = [1, 2, 3].to_enum.lazy.map do
      taken = taken.succ
      _1
    end
      .map(&:succ)
      .filter(&:itself)
    first = enum.next
    assert_equal(2, first)
    assert_equal(1, taken)

    fused = Anthropic::Internal::Util.fused_enum(enum)
    Anthropic::Internal::Util.close_fused!(fused)
    assert_equal(1, taken)
  end

  def test_close_fused_sse_chain
    taken = 0
    enum = [1, 2, 3].to_enum.lazy.map do
      taken = taken.succ
      _1
    end
      .map(&:succ)
      .filter(&:odd?)
      .map(&:to_s)

    fused_1 = Anthropic::Internal::Util.fused_enum(enum)
    fused_2 = Anthropic::Internal::Util.decode_lines(fused_1)
    fused_3 = Anthropic::Internal::Util.decode_sse(fused_2)

    assert_equal(0, taken)
    Anthropic::Internal::Util.close_fused!(fused_3)
    assert_equal(0, taken)
  end
end

class Anthropic::Test::UtilContentDecodingTest < Minitest::Test
  def test_charset
    cases = {
      "application/json" => Encoding::BINARY,
      "application/json; charset=utf-8" => Encoding::UTF_8,
      "charset=uTf-8 application/json; " => Encoding::UTF_8,
      "charset=UTF-8; application/json; " => Encoding::UTF_8,
      "charset=ISO-8859-1 ;application/json; " => Encoding::ISO_8859_1,
      "charset=EUC-KR ;application/json; " => Encoding::EUC_KR
    }
    text = String.new.force_encoding(Encoding::BINARY)
    cases.each do |content_type, encoding|
      Anthropic::Internal::Util.force_charset!(content_type, text: text)
      assert_equal(encoding, text.encoding)
    end
  end
end

class Anthropic::Test::UtilSseTest < Minitest::Test
  def test_decode_lines
    cases = {
      %w[] => %w[],
      %W[\n\n] => %W[\n \n],
      %W[\n \n] => %W[\n \n],
      %w[a] => %w[a],
      %W[a\nb] => %W[a\n b],
      %W[a\nb\n] => %W[a\n b\n],
      %W[\na b\n] => %W[\n ab\n],
      %W[\na b\n\n] => %W[\n ab\n \n],
      %W[\na b] => %W[\n ab],
      %W[\u1F62E\u200D\u1F4A8] => %W[\u1F62E\u200D\u1F4A8],
      %W[\u1F62E \u200D \u1F4A8] => %W[\u1F62E\u200D\u1F4A8],
      ["\xf0\x9f".b, "\xa5\xba".b] => ["\xf0\x9f\xa5\xba".b],
      ["\xf0".b, "\x9f".b, "\xa5".b, "\xba".b] => ["\xf0\x9f\xa5\xba".b]
    }
    eols = %W[\n \r \r\n]
    cases.each do |enum, expected|
      eols.each do |eol|
        lines = Anthropic::Internal::Util.decode_lines(enum.map { _1.gsub("\n", eol) })
        assert_equal(expected.map { _1.gsub("\n", eol) }, lines.to_a, "eol=#{JSON.generate(eol)}")
      end
    end
  end

  def test_mixed_decode_lines
    cases = {
      %w[] => %w[],
      %W[\r\r] => %W[\r \r],
      %W[\r \r] => %W[\r \r],
      %W[\r\r\r] => %W[\r \r \r],
      %W[\r\r \r] => %W[\r \r \r],
      %W[\r \n] => %W[\r\n],
      %W[\r\r\n] => %W[\r \r\n],
      %W[\n\r] => %W[\n \r]
    }
    cases.each do |enum, expected|
      lines = Anthropic::Internal::Util.decode_lines(enum)
      assert_equal(expected, lines.to_a)
    end
  end

  def test_decode_sse
    cases = {
      "empty input" => {
        [] => []
      },
      "single data event" => {
        [
          "data: hello world\n",
          "\n"
        ] => [
          {data: "hello world\n"}
        ]
      },
      "multiple data lines" => {
        [
          "data: line 1\n",
          "data: line 2\n",
          "\n"
        ] => [
          {data: "line 1\nline 2\n"}
        ]
      },
      "complete event" => {
        [
          "id: 123\n",
          "event: update\n",
          "data: hello world\n",
          "retry: 5000\n",
          "\n"
        ] => [
          {
            event: "update",
            id: "123",
            data: "hello world\n",
            retry: 5000
          }
        ]
      },
      "multiple events" => {
        [
          "event: update\n",
          "data: first\n",
          "\n",
          "event: message\n",
          "data: second\n",
          "\n"
        ] => [
          {event: "update", data: "first\n"},
          {event: "message", data: "second\n"}
        ]
      },
      "comments" => {
        [
          ": this is a comment\n",
          "data: actual data\n",
          "\n"
        ] => [
          {data: "actual data\n"}
        ]
      },
      "invalid retry" => {
        [
          "retry: not a number\n",
          "data: hello\n",
          "\n"
        ] => [
          {data: "hello\n"}
        ]
      },
      "invalid id with null" => {
        [
          "id: bad\0id\n",
          "data: hello\n",
          "\n"
        ] => [
          {data: "hello\n"}
        ]
      },
      "leading space in value" => {
        [
          "data: hello world\n",
          "data:  leading space\n",
          "\n"
        ] => [
          {data: "hello world\n leading space\n"}
        ]
      },
      "colon in value" => {
        [
          "data: {\"a\": \"b:c\"}\n",
          "\n"
        ] => [
          {data: "{\"a\": \"b:c\"}\n"}
        ]
      },
      "no final newline" => {
        [
          "data: hello\n",
          "id: 1"
        ] => [
          {data: "hello\n", id: "1"}
        ]
      },
      "multiple empty lines" => {
        [
          "data: first\n",
          "\n",
          "\n",
          "data: second\n",
          "\n"
        ] => [
          {data: "first\n"},
          {data: "second\n"}
        ]
      },
      "multibyte unicode" => {
        [
          "data: \u1F62E\u200D\u1F4A8\n"
        ] => [
          {data: "\u1F62E\u200D\u1F4A8\n"}
        ]
      }
    }

    cases.each do |name, test_cases|
      test_cases.each do |input, expected|
        actual = Anthropic::Internal::Util.decode_sse(input).map(&:compact)
        assert_equal(expected, actual, name)
      end
    end
  end
end
