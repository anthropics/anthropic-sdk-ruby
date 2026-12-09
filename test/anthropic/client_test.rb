# frozen_string_literal: true

require "open3"
require "tempfile"

require_relative "test_helper"

class AnthropicTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    Thread.current.thread_variable_set(:mock_sleep, [])
  end

  def teardown
    Thread.current.thread_variable_set(:mock_sleep, nil)
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_client_proxy_option
    client = Anthropic::Client.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      proxy: "http://user:p%40s+s@127.0.0.1:9"
    )
    requester = client.requester
    conn = requester.class.connect(
      cert_store: requester.instance_variable_get(:@cert_store),
      url: URI("https://example.com"),
      proxy: requester.instance_variable_get(:@proxy)
    )

    assert_equal(
      ["127.0.0.1", 9, "user", "p@s+s"],
      [conn.proxy_address, conn.proxy_port, conn.proxy_user, conn.proxy_pass]
    )
    assert(conn.proxy?)
    refute(conn.proxy_from_env?)
    refute(conn.started?)
  end

  def test_clients_share_one_cert_store
    cert_stores = Array.new(2) do
      requester = Anthropic::Client.new(api_key: "my-anthropic-api-key").requester
      deadline = Anthropic::Internal::Util.monotonic_secs + 1
      requester.send(:with_pool, URI("https://example.com"), deadline: deadline, &:cert_store)
    end

    assert_kind_of(OpenSSL::X509::Store, cert_stores.first)
    assert_same(*cert_stores)
    refute_same(OpenSSL::SSL::SSLContext::DEFAULT_CERT_STORE, cert_stores.first)
  end

  def test_cert_store_reads_ssl_cert_file_set_after_require
    key = OpenSSL::PKey::EC.generate("prime256v1")
    ca = OpenSSL::X509::Certificate.new
    ca.version = 2
    ca.serial = 1
    ca.subject = ca.issuer = OpenSSL::X509::Name.parse("/CN=example.com test CA")
    ca.public_key = key
    ca.not_before = Time.now - 60
    ca.not_after = Time.now + 3600
    extensions = OpenSSL::X509::ExtensionFactory.new(ca, ca)
    ca.add_extension(extensions.create_extension("basicConstraints", "CA:TRUE", true))
    ca.add_extension(extensions.create_extension("keyUsage", "keyCertSign", true))
    ca.sign(key, "SHA256")

    Tempfile.create(%w[ca .pem]) do |file|
      file.write(ca.to_pem)
      file.close

      program = <<~RUBY
        ENV["SSL_CERT_FILE"] = ARGV.fetch(0)
        requester = Anthropic::Client.new(api_key: "my-anthropic-api-key").requester
        deadline = Anthropic::Internal::Util.monotonic_secs + 1
        cert_store = requester.send(:with_pool, URI("https://example.com"), deadline: deadline, &:cert_store)
        print(cert_store.verify(OpenSSL::X509::Certificate.new(File.read(ARGV.fetch(0)))))
      RUBY
      out, err = Open3.capture3(RbConfig.ruby, "-r./lib/anthropic", "-e", program, file.path)

      assert_equal("true", out, err)
    end
  end

  def test_client_proxy_defaults_to_env
    conn = Anthropic::Internal::Transport::PooledNetRequester.connect(
      cert_store: OpenSSL::X509::Store.new,
      url: URI("https://example.com")
    )
    assert(conn.proxy_from_env?)
  end

  def test_client_proxy_scheme_is_case_insensitive
    client = Anthropic::Client.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      proxy: "HTTP://127.0.0.1:9"
    )
    assert_equal("127.0.0.1", client.requester.instance_variable_get(:@proxy).hostname)
  end

  def test_client_proxy_inspect_redacts_password
    client = Anthropic::Client.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      proxy: "http://user:secret@127.0.0.1:9"
    )
    inspected = client.requester.inspect
    refute_includes(inspected, "secret")
    assert_includes(inspected, "REDACTED")
    assert_equal("secret", client.requester.instance_variable_get(:@proxy).password)
  end

  def test_client_rejects_invalid_proxy
    ["socks5://127.0.0.1:1080", "not a url", "http://"].each do |proxy|
      assert_raises(ArgumentError) do
        Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", proxy: proxy)
      end
    end
  end

  def test_client_default_request_default_retry_attempts
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 3)
  end

  def test_client_given_request_default_retry_attempts
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 3)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_default_request_given_retry_attempts
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {max_retries: 3}
      )
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_given_request_given_retry_attempts
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 3)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {max_retries: 4}
      )
    end

    assert_requested(:any, /./, times: 5)
  end

  def test_client_retry_after_seconds
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 500,
      headers: {"retry-after" => "1.3"},
      body: {}
    )

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 1)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_date
    time_now = Time.now

    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 500,
      headers: {"retry-after" => (time_now + 10).httpdate},
      body: {}
    )

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 1)

    Thread.current.thread_variable_set(:time_now, time_now)
    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end
    Thread.current.thread_variable_set(:time_now, nil)

    assert_requested(:any, /./, times: 2)
    assert_in_delta(10, Thread.current.thread_variable_get(:mock_sleep).last, 1.0)
  end

  def test_client_retry_after_ms
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 500,
      headers: {"retry-after-ms" => "1300"},
      body: {}
    )

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 1)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_past_date
    time_now = Time.now

    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 500,
      headers: {"retry-after" => (time_now - 10).httpdate},
      body: {}
    )

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 1)

    Thread.current.thread_variable_set(:time_now, time_now)
    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end
    Thread.current.thread_variable_set(:time_now, nil)

    assert_requested(:any, /./, times: 2)
    delay = [Anthropic::Client::DEFAULT_INITIAL_RETRY_DELAY, Anthropic::Client::DEFAULT_MAX_RETRY_DELAY].min
    assert_includes((delay * 0.75)..delay, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_large
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 500,
      headers: {"retry-after" => "3600"},
      body: {}
    )

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 1)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(3600, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_default_backoff
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 2)

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_requested(:any, /./, times: 3)
    delay = [Anthropic::Client::DEFAULT_INITIAL_RETRY_DELAY * 2, Anthropic::Client::DEFAULT_MAX_RETRY_DELAY].min
    assert_includes((delay * 0.75)..delay, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_retry_count_header
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    3.times do
      assert_requested(:any, /./, headers: {"x-stainless-retry-count" => _1})
    end
  end

  def test_omit_retry_count_header
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {"x-stainless-retry-count" => nil}}
      )
    end

    assert_requested(:any, /./, times: 3) do
      refute_includes(_1.headers.keys.map(&:downcase), "x-stainless-retry-count")
    end
  end

  def test_overwrite_retry_count_header
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {"x-stainless-retry-count" => "42"}}
      )
    end

    assert_requested(:any, /./, headers: {"x-stainless-retry-count" => "42"}, times: 3)
  end

  def test_request_option_timeout_overrides_client_timeout
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic =
      Anthropic::Client.new(
        base_url: "http://localhost",
        api_key: "my-anthropic-api-key",
        timeout: 30,
        max_retries: 0
      )

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {timeout: 7}
      )
    end

    assert_requested(:any, /./, headers: {"x-stainless-timeout" => "7.0"})
  end

  def test_connection_error_message
    wrap = lambda do |outer, inner|
      raise outer, cause: inner
    rescue StandardError
      outer
    end
    cases = {
      SocketError.new("reset") => "reset",
      wrap.call(IOError.new("closed"), EOFError.new("eof")) => "eof",
      wrap.call(IOError.new("closed"), KeyError.new("fake")) => "KeyError",
      StandardError.new("fake") => "StandardError",
      Errno::EPIPE.new => Errno::EPIPE.new.message,
      IOError.new("closed") => "closed",
      OpenSSL::SSL::SSLError.new("tls") => "tls",
      Net::ProtocolError.new("code") => "code",
      Net::HTTPBadResponse.new("line") => "line",
      Net::HTTPHeaderSyntaxError.new("name") => "name"
    }
    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 0)

    cases.each do |cause, reason|
      stub_request(:any, /./).to_raise(cause)

      e = assert_raises(Anthropic::Errors::APIConnectionError) do
        anthropic.messages.create(
          max_tokens: 1024,
          messages: [{content: "Hello, world", role: :user}],
          model: Anthropic::Model::CLAUDE_OPUS_5_5
        )
      end

      assert_equal("Connection to localhost failed: #{reason}", e.message)
      assert_same(cause, e.cause)
    end
  end

  def test_connection_error_message_without_a_host
    anthropic = Anthropic::Client.new(base_url: "http://", api_key: "my-anthropic-api-key", max_retries: 0)

    e = assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_equal("Connection failed: ArgumentError", e.message)
  end

  def test_timeout_error_message
    cases = {
      ["http://localhost", 0.5] => "Request to localhost timed out after 0.5s",
      ["http://localhost:81", 600] => "Request to localhost:81 timed out after 600s",
      ["https://localhost:443", 1] => "Request to localhost:443 timed out after 1s",
      ["http://user:password@localhost", 1] => "Request to localhost timed out after 1s",
      ["http://[::1]:81", 1] => "Request to [::1]:81 timed out after 1s"
    }

    cases.each do |(base_url, timeout), message|
      stub_request(:any, /./).to_timeout
      anthropic =
        Anthropic::Client.new(
          base_url: base_url,
          api_key: "my-anthropic-api-key",
          timeout: timeout,
          max_retries: 0
        )

      e = assert_raises(Anthropic::Errors::APITimeoutError) do
        anthropic.messages.create(
          max_tokens: 1024,
          messages: [{content: "Hello, world", role: :user}],
          model: Anthropic::Model::CLAUDE_OPUS_5_5
        )
      end

      assert_equal(message, e.message)
    end
  end

  def test_connection_error_omits_what_the_caller_sent
    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 0)
    requests = [
      {headers: {"x-secret" => "fake-head\nfake-tail"}},
      {headers: {"content-type" => "text/plain"}, body: {secret: "fake-body"}}
    ]

    requests.each do |request|
      e = assert_raises(Anthropic::Errors::APIConnectionError) do
        anthropic.request(method: :post, path: "path", **request)
      end

      [e.message, e.inspect].each { refute_includes(_1, "fake") }
    end
  end

  def test_connection_error_message_for_an_unreadable_request_body
    stub_request(:any, /./)
    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 0)
    request = {method: :post, path: "path", headers: {"content-type" => "multipart/form-data"}}
    cases = {
      Pathname("missing") => Errno::ENOENT,
      File.open(__FILE__).tap(&:close) => IOError
    }

    cases.each do |file, cause|
      e = assert_raises(Anthropic::Errors::APIConnectionError) do
        anthropic.request(**request, body: {file: file})
      end

      assert_equal("Connection error.", e.message)
      assert_instance_of(cause, e.cause)
    end
  end

  def test_refused_connection
    socket = Socket.new(:INET, :STREAM)
    socket.bind(Addrinfo.tcp("127.0.0.1", 0))
    port = socket.local_address.ip_port
    WebMock.disable!
    anthropic =
      Anthropic::Client.new(
        base_url: "http://127.0.0.1:#{port}",
        api_key: "my-anthropic-api-key",
        max_retries: 0
      )

    e = assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_match(/\AConnection to 127\.0\.0\.1:#{port} failed: Connection refused/, e.message)
    assert_includes(e.backtrace_locations.map(&:base_label), __method__.to_s)
  ensure
    WebMock.enable!
    socket&.close
  end

  def test_connection_lost_while_reading_the_body
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread =
      Thread.new do
        socket = server.accept
        socket.readpartial(4096)
        socket.write("HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ntransfer-encoding: chunked\r\n\r\n5\r\n{")
        socket.close_write
        socket.read
        socket.close
      end
    WebMock.disable!
    anthropic =
      Anthropic::Client.new(
        base_url: "http://127.0.0.1:#{port}",
        api_key: "my-anthropic-api-key",
        max_retries: 0
      )

    e = assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5
      )
    end

    assert_equal("Connection to 127.0.0.1:#{port} failed: end of file reached", e.message)
    assert_includes(e.backtrace_locations.map(&:base_label), __method__.to_s)
  ensure
    WebMock.enable!
    thread&.join
    server&.close
  end

  def test_connection_lost_while_sending_the_request_body
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread =
      Thread.new do
        socket = server.accept
        socket.readpartial(4096)
        socket.close
      end
    WebMock.disable!
    anthropic =
      Anthropic::Client.new(
        base_url: "http://127.0.0.1:#{port}",
        api_key: "my-anthropic-api-key",
        max_retries: 0
      )
    request = {method: :post, path: "path", headers: {"content-type" => "multipart/form-data"}}
    larger_than_the_socket_buffers = StringIO.new("a" * (2**24))

    e = assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.request(**request, body: {file: larger_than_the_socket_buffers})
    end

    assert_match(/\AConnection to 127\.0\.0\.1:#{port} failed: /, e.message)
  ensure
    WebMock.enable!
    thread&.join
    server&.close
  end

  def test_non_json_error_body
    ["length limit exceeded", ""].each do |body|
      stub_request(:post, "http://localhost/v1/messages").to_return(
        status: 413,
        headers: {"content-type" => "text/plain"},
        body: body
      )

      anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

      e = assert_raises(Anthropic::Errors::APIStatusError) do
        anthropic.messages.create(
          max_tokens: 1024,
          messages: [{content: "Hello, world", role: :user}],
          model: Anthropic::Model::CLAUDE_OPUS_5_5
        )
      end
      assert_equal(413, e.status)
      assert_equal(body, e.body)
      assert_equal("413 #{body.empty? ? 'status code (no body)' : body} (path: #{e.url.path})", e.message)
    end
  end

  def test_beta_header_merges_endpoint_default_with_betas_param
    stub_request(:get, "http://localhost/v1/vaults")
      .to_return_json(status: 200, body: {data: [], next_page: nil})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    anthropic.beta.vaults.list(betas: ["agent-memory-2026-07-22"])

    assert_requested(:get, "http://localhost/v1/vaults") do |req|
      sent = req.headers["Anthropic-Beta"].split(",").map(&:strip)
      assert_includes(sent, "managed-agents-2026-04-01")
      assert_includes(sent, "agent-memory-2026-07-22")
    end
  end

  def test_beta_header_merges_endpoint_default_with_extra_headers
    stub_request(:get, "http://localhost/v1/files")
      .to_return_json(status: 200, body: {data: [], has_more: false})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    anthropic.beta.files.list(
      betas: ["files-api-2025-04-14"],
      request_options: {extra_headers: {"anthropic-beta" => "some-other-beta"}}
    )

    assert_requested(:get, "http://localhost/v1/files") do |req|
      sent = req.headers["Anthropic-Beta"].split(",").map(&:strip)
      assert_equal(%w[files-api-2025-04-14 some-other-beta], sent)
    end
  end

  def test_extra_headers_override_auth_survives_retry
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-opus-4-6",
        request_options: {extra_headers: {"authorization" => "caller-override"}}
      )
    end

    assert_requested(:any, /./, headers: {"authorization" => "caller-override"}, times: 3)
  end

  def test_extra_headers_nil_authorization_survives_retry
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 500, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-opus-4-6",
        request_options: {extra_headers: {"authorization" => nil}}
      )
    end

    assert_requested(:any, /./, times: 3) do
      refute_includes(_1.headers.keys.map(&:downcase), "authorization")
    end
  end

  def test_client_redirect_307
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {}}
      )
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first

    assert_requested(:any, "http://localhost/redirected", times: Anthropic::Client::MAX_REDIRECTS) do
      assert_equal(recorded.method, _1.method)
      assert_equal(recorded.body, _1.body)
      assert_equal(
        recorded.headers.transform_keys(&:downcase)["content-type"],
        _1.headers.transform_keys(&:downcase)["content-type"]
      )
    end
  end

  def test_client_redirect_303
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 303,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:get, "http://localhost/redirected").to_return(
      status: 303,
      headers: {"location" => "/redirected"}
    )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {}}
      )
    end

    assert_requested(:get, "http://localhost/redirected", times: Anthropic::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "content-type")
      assert_nil(_1.body)
    end
  end

  def test_error_event_in_a_stream_has_the_url_that_was_sent
    stub_request(:get, "http://localhost/foo").to_return(status: 307, headers: {"location" => "/redirected"})
    stub_request(:get, "http://localhost/redirected").to_return(
      headers: {"content-type" => "text/event-stream"},
      body: "event: error\ndata: {}\n\n"
    )
    client = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")
    stream = client.request(method: :get, path: "foo", stream: Anthropic::Internal::Stream)

    e = assert_raises(Anthropic::Errors::APIStatusError) { stream.to_a }

    assert_equal("http://localhost/redirected", e.url.to_s)
  end

  def test_client_redirect_auth_keep_same_origin
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first
    auth_header = recorded.headers.transform_keys(&:downcase).fetch("authorization")

    assert_equal("Bearer xyz", auth_header)
    assert_requested(:any, "http://localhost/redirected", times: Anthropic::Client::MAX_REDIRECTS) do
      auth_header = _1.headers.transform_keys(&:downcase).fetch("authorization")
      assert_equal("Bearer xyz", auth_header)
    end
  end

  def test_client_redirect_auth_strip_cross_origin
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 307,
      headers: {"location" => "https://example.com/redirected"},
      body: {}
    )
    stub_request(:any, "https://example.com/redirected").to_return(
      status: 307,
      headers: {"location" => "https://example.com/redirected"}
    )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    assert_raises(Anthropic::Errors::APIConnectionError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    assert_requested(:any, "https://example.com/redirected", times: Anthropic::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "authorization")
    end
  end

  def test_client_redirect_auth_strip_cross_origin_survives_retry
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      status: 307,
      headers: {"location" => "https://example.com/redirected"},
      body: {}
    )
    stub_request(:any, "https://example.com/redirected")
      .to_return_json(status: 500, headers: {"retry-after-ms" => "1"}, body: {})
      .then.to_return_json(status: 200, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    anthropic.messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: Anthropic::Model::CLAUDE_OPUS_5,
      request_options: {extra_headers: {"x-api-key" => "set-by-hand"}}
    )

    assert_requested(:any, "https://example.com/redirected", times: 2) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "authorization")
      refute_includes(headers, "x-api-key")
    end
  end

  def test_custom_request_path_resolves_against_base_url
    stub_request(:get, /./).to_return_json(status: 200, body: {})
    client = Anthropic::Client.new(base_url: "http://localhost/prefix", api_key: "my-anthropic-api-key")

    {
      "v1/thing" => ["localhost", "/prefix/v1/thing"],
      "/v1/thing" => ["localhost", "/prefix/v1/thing"],
      "//example.com/v1/thing" => ["localhost", "/prefix/example.com/v1/thing"],
      "/https://example.com/v1/thing" => ["localhost", "/prefix/https://example.com/v1/thing"],
      "https://example.com/v1/thing" => ["example.com", "/v1/thing"]
    }.each do |path, expected|
      WebMock.reset_executed_requests!
      client.request(method: :get, path: path)
      recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first
      assert_equal(expected, [recorded.uri.host, recorded.uri.path], "path #{path.inspect}")
    end
  end

  def test_every_attempt_has_the_qualifiers
    stub_request(:get, /./).to_return_json(status: 500, body: {})
    client = Anthropic::Client.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      max_retries: 1
    )
    seen = []
    client.define_singleton_method(:send_request) do |request, **options|
      seen << request.fetch(:qualifiers)
      super(request, **options)
    end

    assert_raises(Anthropic::Errors::InternalServerError) do
      client.request(method: :get, path: "cards", qualifiers: {variant: "b"})
    end

    assert_equal([{variant: "b"}] * 2, seen)
  end

  def test_binary_response_keeps_its_bytes_whatever_the_content_type
    client = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    {
      "application/json" => Encoding::BINARY,
      "application/x-ndjson" => Encoding::BINARY,
      "text/event-stream" => Encoding::BINARY,
      "text/plain; charset=utf-8" => Encoding::UTF_8
    }.each do |content_type, encoding|
      stub_request(:get, "http://localhost/download").to_return(
        status: 200,
        headers: {"content-type" => content_type},
        body: "{}"
      )

      downloaded = client.request(method: :get, path: "download", model: StringIO)

      assert_instance_of(StringIO, downloaded, content_type)
      assert_equal("{}", downloaded.string, content_type)
      assert_equal(encoding, downloaded.string.encoding, content_type)
    end
  end

  def test_default_headers
    stub_request(:post, "http://localhost/v1/messages").to_return_json(status: 200, body: {})

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    anthropic.messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: Anthropic::Model::CLAUDE_OPUS_5_5
    )

    assert_requested(:any, /./) do |req|
      headers = req.headers.transform_keys(&:downcase)
      expected = req.body.nil? ? ["accept"] : %w[accept content-type]
      headers.fetch_values(*expected).each { refute_empty(_1) }
    end
  end

  def test_nonstreaming_timeout_calculation_normal
    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    # Should not raise an error for reasonable token counts
    timeout = anthropic.calculate_nonstreaming_timeout(1024)
    assert_equal(Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS, timeout)
  end

  def test_nonstreaming_timeout_calculation_raises_for_large_tokens
    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    # Should raise an error for very large token counts (> 128k)
    assert_raises(ArgumentError) do
      anthropic.calculate_nonstreaming_timeout(150_000)
    end
  end

  def test_nonstreaming_timeout_calculation_with_model_limit
    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    # Should not raise error when max_tokens is below model's nonstreaming limit
    timeout = anthropic.calculate_nonstreaming_timeout(4000, 8192)
    assert_equal(Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS, timeout)

    # Should raise error when max_tokens exceeds model's nonstreaming limit
    assert_raises(ArgumentError) do
      anthropic.calculate_nonstreaming_timeout(9000, 8192)
    end
  end

  def test_nonstreaming_timeout_calculation_correctly_checks_model_limits
    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")
    model = :"claude-opus-4-20250514"
    limit = Anthropic::Client::MODEL_NONSTREAMING_TOKENS[model]

    # Make sure we can get the limit based on the model
    assert_kind_of(Integer, limit, "Model limit should be an integer")
    assert_operator(limit, :>, 0, "Model limit should be positive")

    # Test that the method handles model limits correctly
    assert_equal(
      anthropic.calculate_nonstreaming_timeout(1000, limit),
      Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS,
      "Should return default timeout when tokens are within limit"
    )

    assert_raises(ArgumentError, "Should raise error when tokens exceed model limit") do
      anthropic.calculate_nonstreaming_timeout(limit + 1000, limit)
    end
  end

  def test_status_error_type_field
    stub_request(:post, "http://localhost/v1/messages")
      .to_return_json(
        status: 400,
        body: {type: "error", error: {type: "invalid_request_error", message: "Bad request"}}
      )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    err = assert_raises(Anthropic::Errors::BadRequestError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello", role: :user}],
        model: :"claude-opus-4-6"
      )
    end

    assert_equal(:invalid_request_error, err.type)
    assert_equal(400, err.status)
  end

  def test_status_error_type_field_nil_when_absent
    stub_request(:post, "http://localhost/v1/messages")
      .to_return_json(status: 500, body: {message: "Internal error"})

    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 0)

    err = assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello", role: :user}],
        model: :"claude-opus-4-6"
      )
    end

    assert_nil(err.type)
  end

  def test_status_error_type_field_nil_when_error_is_not_a_hash
    anthropic =
      Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key", max_retries: 0)
    statuses = {403 => Anthropic::Errors::PermissionDeniedError, 502 => Anthropic::Errors::InternalServerError}
    bodies = [
      {error: "Bad gateway"},
      {error: ["Bad gateway"]},
      {error: nil},
      "Bad gateway",
      [{error: {code: 403, message: "Permission denied on resource", status: "PERMISSION_DENIED"}}]
    ]

    statuses.to_a.product(bodies).each do |(status, error_class), body|
      stub_request(:post, "http://localhost/v1/messages")
        .to_return_json(status: status, body: JSON.generate(body))

      err = assert_raises(error_class, "#{status} #{body}") do
        anthropic.messages.create(
          max_tokens: 1024,
          messages: [{content: "Hello", role: :user}],
          model: :"claude-opus-4-6"
        )
      end

      assert_nil(err.type)
      assert_equal(status, err.status)
      assert_equal(body, err.body)
    end
  end

  def test_status_error_request_id_and_workspace_id
    stub_request(:post, "http://localhost/v1/messages")
      .to_return_json(
        status: 400,
        headers: {"Request-Id" => "req_123", "Anthropic-Workspace-Id" => "wrkspc_123"},
        body: {type: "error", error: {type: "invalid_request_error", message: "Bad request"}}
      )

    anthropic = Anthropic::Client.new(base_url: "http://localhost", api_key: "my-anthropic-api-key")

    err = assert_raises(Anthropic::Errors::BadRequestError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello", role: :user}],
        model: :"claude-opus-4-6"
      )
    end

    assert_equal("req_123", err.request_id)
    assert_equal("wrkspc_123", err.workspace_id)
  end

  def test_api_error_request_id_and_workspace_id_nil_without_headers
    err = Anthropic::Errors::APIConnectionError.new(url: URI("http://localhost"))

    assert_nil(err.request_id)
    assert_nil(err.workspace_id)
  end
end
