# frozen_string_literal: true

require "socket"

require_relative "../../test_helper"

class Anthropic::Test::BaseClientTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  APIRequest = Anthropic::APIRequest
  APIResponse = Anthropic::APIResponse
  Client = Anthropic::Client
  Errors = Anthropic::Errors
  Middleware = Anthropic::Middleware
  RetryControl = Anthropic::Internal::Transport::RetryControl

  URL = %r{\Ahttp://localhost/things}

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    Thread.current.thread_variable_set(:mock_sleep, [])
    @sent = []
    # Tests of other classes run in other threads at the same time, and their requests get here too.
    thread = Thread.current
    WebMock.after_request { |request, _response| @sent << request if Thread.current.equal?(thread) }
  end

  def teardown
    Thread.current.thread_variable_set(:mock_sleep, nil)
    WebMock.reset!
    WebMock.reset_callbacks
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def client(klass = Client, **opts)
    klass.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      **opts
    )
  end

  def client_class(&blk) = Class.new(Client, &blk)

  def post(client, **options)
    client.request(method: :post, path: "things", body: {name: "a", tags: ["b"]}, options: options)
  end

  def stub_statuses(*statuses)
    stub_request(:post, URL).to_return_json(*statuses.map { {status: _1, body: {id: "thing"}} })
  end

  def capture(into)
    lambda do |req, nxt|
      into << req
      nxt.call(req)
    end
  end

  def test_middleware_runs_outermost_first
    stub_statuses(200)
    trace = []
    named = ->(name) { ->(req, nxt) { nxt.call(req.tap { trace << name }) } }
    klass = client_class { define_method(:provider_middleware) { named.call(:provider) } }

    post(
      client(klass, middleware: [named.call(:first), named.call(:second)]),
      middleware: named.call(:request)
    )

    assert_equal([:first, :second, :request, :provider], trace)
  end

  def test_middleware_can_be_an_object
    stub_statuses(200)
    klass = Class.new do
      include Anthropic::Middleware

      attr_reader :request

      def call(request, nxt)
        @request = request
        nxt.call(request)
      end
    end
    middleware = klass.new

    post(client(middleware: middleware))

    assert_kind_of(APIRequest, middleware.request)
  end

  def test_middleware_without_call
    middleware = Class.new { include Middleware }.new

    assert_raises(NotImplementedError) { post(client(middleware: middleware)) }
  end

  def test_middleware_runs_once_per_attempt
    stub_statuses(500, 500, 200)
    seen = []
    counter = lambda do |req, nxt|
      req.metadata[:attempts] = req.metadata.fetch(:attempts, 0) + 1
      nxt.call(req)
    end

    post(client(middleware: [capture(seen), counter], max_retries: 2))

    assert_equal([0, 1, 2], seen.map(&:retry_count))
    assert_equal([false, true, true], seen.map(&:retry?))
    assert_equal(3, seen.last.metadata[:attempts])
    assert_equal(3, @sent.length)
  end

  def test_request_is_frozen
    stub_statuses(200)
    seen = []
    tags = [+"b"]

    client(middleware: capture(seen)).request(method: :post, path: "things", body: {tags: tags})

    seen => [req]
    assert_raises(FrozenError) { req.headers["x-thing"] = "v" }
    assert_raises(FrozenError) { req.headers.each_value { _1 << "v" } }
    assert_raises(FrozenError) { req.body[:tags] << "c" }
    assert_raises(FrozenError) { req.body[:tags].first << "c" }
    assert_raises(FrozenError) { req.url.path << "c" }
    assert_raises(FrozenError) { req.options[:timeout] = 1 }
    refute(tags.frozen? || tags.first.frozen?)
  end

  def test_with_changes_what_is_sent
    stub_statuses(200)
    seen = []
    change = lambda do |req, nxt|
      nxt.call(req.with(headers: req.headers.merge("x-thing" => "v"), body: req.body.merge(name: "z")))
    end

    post(client(middleware: [capture(seen), change]))

    assert_equal("a", seen.first.body[:name])
    refute(seen.first.headers.key?("x-thing"))
    assert_equal("v", @sent.first.headers["X-Thing"])
    assert_equal({"name" => "z", "tags" => ["b"]}, JSON.parse(@sent.first.body))
  end

  def test_body_that_a_middleware_edits_between_two_sends
    stub_statuses(200)
    twice = lambda do |req, nxt|
      body = req.body.dup
      nxt.call(req.with(body: body))
      body[:name] = "z"
      nxt.call(req.with(body: body))
    end

    post(client(middleware: twice))

    assert_equal(%w[a z], @sent.map { JSON.parse(_1.body)["name"] })
  end

  def test_with_refuses_an_unknown_member
    stub_statuses(200)
    seen = []
    post(client(middleware: capture(seen)))

    assert_raises(ArgumentError) { seen.first.with(nope: 1) }
  end

  def test_request_describes_the_call
    stub_statuses(200)
    seen = []

    post(client, middleware: capture(seen), timeout: 7.5, extra_headers: {"x-thing" => "v"})

    seen => [req]
    assert_equal(:post, req.method)
    assert_equal("/things", req.url.path)
    assert_equal({name: "a", tags: ["b"]}, req.body)
    assert_equal("v", req.headers["x-thing"])
    assert_equal({timeout: 7.5, extra_headers: {"x-thing" => "v"}}, req.options)
    assert_in_delta(7.5, req.timeout)
    refute(req.streaming?)
  end

  def test_error_status_is_returned_to_middleware
    {400 => false, 500 => true}.each do |status, retryable|
      stub_statuses(status)
      seen = nil
      middleware = ->(req, nxt) { seen = nxt.call(req) }

      assert_raises(Anthropic::Errors::APIStatusError) do
        post(client(middleware: middleware, max_retries: 0))
      end
      assert_equal(status, seen.status)
      assert_equal(retryable, seen.retryable?)
    end
  end

  def test_connection_error_is_raised_to_middleware
    stub_request(:post, URL).to_timeout
    seen = nil
    middleware = lambda do |req, nxt|
      nxt.call(req)
    rescue Anthropic::Errors::APIConnectionError => e
      seen = e
      raise
    end

    error = assert_raises(Anthropic::Errors::APIConnectionError) do
      post(client(middleware: middleware, max_retries: 0))
    end
    assert_same(seen, error)
  end

  def wrapped_retryable_error
    raise Anthropic::Errors::RetryableError
  rescue Anthropic::Errors::RetryableError
    begin
      raise "wrapped"
    rescue RuntimeError => e
      e
    end
  end

  def test_retryable_error_is_retried
    [Errors::RetryableError.new, wrapped_retryable_error].each do |error|
      stub_statuses(200)
      calls = 0
      middleware = lambda do |req, nxt|
        calls += 1
        raise error if calls == 1
        nxt.call(req)
      end

      post(client(middleware: middleware))

      assert_equal(2, calls)
      assert_equal(1, @sent.length)
      @sent.clear
    end
  end

  def test_retryable_error_is_raised_after_the_last_retry
    error = wrapped_retryable_error
    calls = 0
    middleware = lambda do |_req, _nxt|
      calls += 1
      raise error
    end

    assert_same(error, assert_raises(RuntimeError) { post(client(middleware: middleware, max_retries: 1)) })
    assert_equal(2, calls)
  end

  def test_other_errors_are_not_retried
    calls = 0
    middleware = lambda do |_req, _nxt|
      calls += 1
      raise IOError
    end

    assert_raises(IOError) { post(client(middleware: middleware)) }
    assert_equal(1, calls)
  end

  def test_retryable_error_waits_as_long_as_the_response_asked
    stub_request(:post, URL).to_return(status: 429, headers: {"retry-after" => "30"}, body: "{}")
    middleware = lambda do |req, nxt|
      nxt.call(req)
      raise Anthropic::Errors::RetryableError
    end

    assert_raises(Anthropic::Errors::RetryableError) do
      post(client(middleware: middleware, max_retries: 1))
    end
    assert_equal([30.0], Thread.current.thread_variable_get(:mock_sleep))
  end

  def test_request_that_a_middleware_sends_is_retried_without_starting_the_call_over
    stub_statuses(200).then.to_timeout
    middleware = lambda do |req, nxt|
      nxt.call(req)
      RetryControl.of(req).send_with_retries(req.with(body: {name: "b"}), nxt)
    end

    assert_raises(Anthropic::Errors::APITimeoutError) do
      post(client(middleware: middleware, max_retries: 2))
    end
    assert_equal(%w[a b b b], @sent.map { JSON.parse(_1.body).fetch("name") })
  end

  def test_redirect_of_a_request_from_a_middleware_is_not_followed
    stub_statuses(200).then.to_return(status: 307, headers: {"location" => "http://example.com/things"})
    middleware = lambda do |req, nxt|
      nxt.call(req)
      RetryControl.of(req).send_with_retries(req, nxt)
    end

    assert_raises(Anthropic::Errors::APIConnectionError) { post(client(middleware: middleware)) }
    assert_equal(%w[localhost localhost], @sent.map { _1.uri.host })
  end

  def test_middleware_can_stop_retries
    stub_statuses(503)
    fail_after = ->(_res) { raise Anthropic::Errors::RetryableError }
    [:itself.to_proc, fail_after].each do |finish|
      middleware = lambda do |req, nxt|
        RetryControl.of(req).stop_retries
        finish.call(nxt.call(req))
      end

      assert_raises(Anthropic::Errors::Error) { post(client(middleware: middleware)) }
      assert_equal(1, @sent.length)
      @sent.clear
    end
  end

  def test_middleware_can_answer_without_a_request
    middleware = lambda do |req, _nxt|
      Anthropic::APIResponse.new(
        status: 200,
        headers: {"content-type" => "application/json"},
        body: JSON.generate(id: "made up"),
        request: req
      )
    end

    assert_equal({id: "made up"}, post(client(middleware: middleware)))
    assert_empty(@sent)
  end

  def test_middleware_must_return_a_response
    stub_statuses(200)

    assert_raises(TypeError) { post(client(middleware: ->(req, nxt) { nxt.call(req).status })) }
  end

  def test_redirect_from_middleware_is_followed
    stub_request(:post, "http://localhost/elsewhere").to_return_json(status: 200, body: {id: "elsewhere"})
    middleware = lambda do |req, nxt|
      next nxt.call(req) if req.url.path == "/elsewhere"
      APIResponse.new(status: 307, headers: {"location" => "/elsewhere"})
    end

    assert_equal({id: "elsewhere"}, post(client(middleware: middleware)))
    assert_equal(["/elsewhere"], @sent.map { _1.uri.path })
  end

  def test_errors_name_the_url_that_was_requested
    stub_request(:post, "http://localhost/elsewhere").to_return_json(status: 400, body: {})
    klass = client_class do
      define_method(:provider_middleware) do
        ->(req, nxt) { nxt.call(req.with(url: URI.join(req.url, "/elsewhere"))) }
      end
    end

    error = assert_raises(Anthropic::Errors::BadRequestError) { post(client(klass)) }
    assert_equal("/elsewhere", error.url.path)
  end

  def test_parse_leaves_the_body_for_the_caller
    stub_statuses(200)
    parsed = []
    middleware = lambda do |req, nxt|
      nxt.call(req).tap { |res| 2.times { parsed << res.parse } }
    end

    assert_equal({id: "thing"}, post(client(middleware: middleware)))
    assert_equal({id: "thing"}, parsed.first)
    assert_same(*parsed)
  end

  def test_parse_applies_unwrap
    stub_request(:post, URL).to_return_json(status: 200, body: {data: {id: "thing"}})
    parsed = nil
    middleware = ->(req, nxt) { nxt.call(req).tap { parsed = _1.parse } }

    result = client(middleware: middleware).request(method: :post, path: "things", unwrap: :data)

    assert_equal({id: "thing"}, parsed)
    assert_equal(parsed, result)
  end

  def test_body_read_without_buffering
    stub_statuses(200)
    middleware = ->(req, nxt) { nxt.call(req).tap { _1.body.to_a } }

    assert_raises(Anthropic::APIResponse::ConsumedBodyError) { post(client(middleware: middleware)) }
  end

  def test_body_read_after_buffering
    stub_statuses(200)
    body = nil
    middleware = ->(req, nxt) { nxt.call(req).tap { body = _1.buffer!.body.to_a.join } }

    assert_equal({id: "thing"}, post(client(middleware: middleware)))
    assert_equal({"id" => "thing"}, JSON.parse(body))
  end

  def test_wrap_body_changes_what_the_caller_gets
    stub_statuses(200)
    middleware = lambda do |req, nxt|
      nxt.call(req).wrap_body { |chunks| chunks.lazy.map { _1.sub("thing", "other") } }
    end

    assert_equal({id: "other"}, post(client(middleware: middleware)))
  end

  def test_response_built_on_the_real_body_is_whole
    stub_statuses(200)
    decoder = lambda do |req, nxt|
      res = nxt.call(req)
      body = Enumerator.new { |y| res.body.each { y << _1 } }
      APIResponse.new(status: res.status, headers: res.headers, body: body, request: req)
    end
    klass = client_class { define_method(:provider_middleware) { decoder } }

    assert_equal({id: "thing"}, post(client(klass)))
  end

  # One more than the connections that the client keeps for an origin.
  CALLS = Anthropic::Internal::Transport::PooledNetRequester::DEFAULT_MAX_CONNECTIONS + 1

  def test_unread_response_that_a_middleware_replaced_frees_its_connection
    stub_statuses(500)
    replace = lambda do |req, nxt|
      nxt.call(req)
      APIResponse.new(status: 200, headers: {"content-type" => "application/json"}, body: "{}")
    end
    subject = client(middleware: replace, timeout: 0.5)

    CALLS.times { post(subject) }

    assert_equal(CALLS, @sent.length)
  end

  def test_unread_response_of_an_earlier_call_of_next_frees_its_connection
    stub_statuses(200)
    twice = lambda do |req, nxt|
      nxt.call(req)
      nxt.call(req)
    end
    subject = client(middleware: twice, timeout: 0.5)

    CALLS.times { post(subject) }

    assert_equal(CALLS * 2, @sent.length)
  end

  def test_unread_stream_of_a_request_from_a_middleware_frees_its_connection
    stub_statuses(200)
    middleware = lambda do |req, nxt|
      RetryControl.of(req).send_with_retries(req, nxt)
      nxt.call(req)
    end
    subject = client(middleware: middleware, timeout: 0.5)
    stream_class = Class.new { def initialize(**) = nil }

    CALLS.times { subject.request(method: :post, path: "things", stream: stream_class) }

    assert_equal(CALLS * 2, @sent.length)
  end

  def test_streaming_response_is_buffered_only_by_force
    response = APIResponse.new(status: 200, body: %w[a b].each, streaming: true)

    assert_raises(ArgumentError) { response.buffer! }
    assert_equal(%w[a b], response.buffer!(force: true).body)
  end

  def test_response_does_not_alias_the_array_it_was_given
    chunks = %w[a b]
    response = APIResponse.new(status: 200, body: chunks)
    chunks << "c"

    assert_equal(%w[a b], response.body)
  end

  def test_retry_request_decides_which_statuses_are_retried
    stub_statuses(418, 200)
    klass = client_class do
      define_method(:retry_request?) { |status, headers:| status == 418 || super(status, headers: headers) }
    end

    assert_equal({id: "thing"}, post(client(klass)))
    assert_equal(2, @sent.length)
  end

  # Answers one connection with each of `responses` and closes it. WebMock reads a whole body before the client gets
  # the response, so a body that stops midway needs a real server.
  def serve(*responses, klass: Client, **opts)
    WebMock.disable!
    server = TCPServer.new("127.0.0.1", 0)
    requests = []
    thread = Thread.new do
      responses.each do |response|
        socket = server.accept
        requests << socket.readpartial(65_536)
        response.is_a?(Proc) ? response.call(socket) : socket.write(response)
        socket.close
      end
    end
    yield(client(klass, base_url: "http://127.0.0.1:#{server.addr[1]}", timeout: 5.0, **opts), requests)
  ensure
    thread&.kill
    server&.close
    WebMock.enable!
  end

  WHOLE = "HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ncontent-length: 14\r\n\r\n{\"id\":\"thing\"}"

  def dropped(*headers, content_type: "application/json", status: "200 OK")
    [
      "HTTP/1.1 #{status}",
      "content-type: #{content_type}",
      "transfer-encoding: chunked",
      *headers,
      "",
      "5",
      "{\"id\""
    ]
      .join("\r\n")
  end

  def test_body_dropped_midway_is_retried
    statuses = []
    middleware = ->(req, nxt) { nxt.call(req).tap { statuses << _1.status } }

    serve(dropped, WHOLE) do |client, requests|
      assert_equal(
        {id: "thing"},
        client.request(method: :get, path: "things", options: {middleware: middleware})
      )
      assert_equal(2, requests.length)
      assert_equal([200, 200], statuses)
    end
  end

  def test_body_dropped_midway_is_retried_up_to_max_retries
    serve(dropped, dropped, dropped, WHOLE) do |client, requests|
      assert_raises(Anthropic::Errors::APIConnectionError) do
        client.request(method: :get, path: "things", options: {max_retries: 2})
      end
      assert_equal(3, requests.length)
    end
  end

  def test_error_with_a_body_dropped_midway_keeps_its_status
    serve(dropped(status: "400 Bad Request"), WHOLE) do |client, requests|
      error = assert_raises(Anthropic::Errors::APIStatusError) { client.request(method: :get, path: "things") }
      assert_equal(400, error.status)
      assert_equal(1, requests.length)
    end
  end

  def test_retryable_error_with_a_body_dropped_midway_is_retried
    serve(dropped(status: "429 Too Many Requests"), WHOLE) do |client, requests|
      assert_equal({id: "thing"}, client.request(method: :get, path: "things"))
      assert_equal(2, requests.length)
    end
  end

  def test_body_dropped_midway_is_not_retried_when_the_server_says_so
    serve(dropped("x-should-retry: false"), WHOLE) do |client, requests|
      assert_raises(Anthropic::Errors::APIConnectionError) { client.request(method: :get, path: "things") }
      assert_equal(1, requests.length)
    end
  end

  def test_body_dropped_while_a_middleware_reads_it_is_not_retried_when_the_server_says_so
    middleware = ->(req, nxt) { nxt.call(req).buffer! }

    serve(dropped("x-should-retry: false"), WHOLE) do |client, requests|
      assert_raises(Anthropic::Errors::APIConnectionError) do
        client.request(method: :get, path: "things", options: {middleware: middleware})
      end
      assert_equal(1, requests.length)
    end
  end

  def test_dropped_body_of_a_request_from_a_middleware_is_not_retried_when_the_server_says_so
    middleware = ->(req, nxt) { RetryControl.of(req).send_with_retries(req, nxt) }

    serve(dropped("x-should-retry: false"), WHOLE) do |client, requests|
      assert_raises(Anthropic::Errors::APIConnectionError) do
        client.request(method: :get, path: "things", options: {middleware: middleware})
      end
      assert_equal(1, requests.length)
    end
  end

  def test_retryable_error_is_retried_whatever_the_server_says
    stub_request(:post, URL).to_return_json(
      {status: 409, headers: {"x-should-retry" => "false"}, body: {}},
      {status: 200, body: {id: "thing"}}
    )
    middleware = lambda do |req, nxt|
      nxt.call(req).tap { raise Anthropic::Errors::RetryableError if _1.status == 409 }
    end

    assert_equal({id: "thing"}, post(client(middleware: middleware)))
    assert_equal(2, @sent.length)
  end

  def test_connection_error_is_retried_whatever_an_earlier_response_of_the_attempt_said
    stub_request(:post, URL)
      .to_return_json(status: 409, headers: {"x-should-retry" => "false"}, body: {})
      .then.to_timeout
      .then.to_return_json(status: 200, body: {id: "thing"})
    middleware = lambda do |req, nxt|
      res = nxt.call(req)
      res.status == 409 ? nxt.call(req) : res
    end

    assert_equal({id: "thing"}, post(client(middleware: middleware)))
  end

  class RawStream
    attr_reader :stream

    def initialize(stream:, **) = @stream = stream
  end

  def open_stream(client, **options)
    client.request(method: :get, path: "things", stream: RawStream, options: options).stream
  end

  def test_stream_dropped_midway_is_not_retried
    serve(dropped(content_type: "text/event-stream"), WHOLE) do |client, requests|
      stream = open_stream(client)

      assert_raises(Anthropic::Errors::APIConnectionError) { stream.to_a }
      assert_equal(1, requests.length)
    end
  end

  # Opens a stream, then waits for each of `pauses` before it sends an event.
  def stream_events(*pauses)
    lambda do |socket|
      socket.write("HTTP/1.1 200 OK\r\ncontent-type: text/event-stream\r\ntransfer-encoding: chunked\r\n\r\n")
      pauses.each do |pause|
        sleep(pause)
        socket.write("9\r\ndata: a\n\n\r\n")
      end
      socket.write("0\r\n\r\n")
    end
  end

  def test_default_timeout_ends_once_a_stream_opens
    klass = client_class { const_set(:DEFAULT_TIMEOUT_IN_SECONDS, 0.5) }

    serve(stream_events(0.3, 0.3, 0.3), klass: klass, timeout: nil) do |client|
      assert_equal(3, open_stream(client).count)
    end
  end

  def test_timeout_that_the_caller_set_limits_the_whole_stream
    [[{timeout: 0.5}, {}], [{timeout: nil}, {timeout: 0.5}]].each do |opts, options|
      serve(stream_events(0.3, 0.3, 0.3), **opts) do |client|
        stream = open_stream(client, **options)

        assert_raises(Anthropic::Errors::APITimeoutError) { stream.to_a }
      end
    end
  end

  def test_stream_idle_timeout_ends_a_silent_stream
    [
      [[0, 4], {stream_idle_timeout: 0.1}, {}],
      [[4], {}, {stream_idle_timeout: 0.1}]
    ].each do |pauses, opts, options|
      serve(stream_events(*pauses), **opts) do |client, requests|
        stream = open_stream(client, **options)

        assert_raises(Anthropic::Errors::APITimeoutError) { stream.to_a }
        assert_equal(1, requests.length)
      end
    end
  end

  def test_nil_stream_idle_timeout_is_no_limit
    serve(stream_events(0.3), stream_idle_timeout: 0.1) do |client|
      assert_equal(1, open_stream(client, stream_idle_timeout: nil).count)
    end
  end

  def test_stream_idle_timeout_does_not_run_while_the_caller_handles_an_event
    serve(stream_events(0, 0), stream_idle_timeout: 0.2) do |client|
      # `sleep` does not wait in this thread.
      assert_equal(2, open_stream(client).map { IO.select(nil, nil, nil, 0.4) }.length)
    end
  end

  def test_stream_idle_timeout_does_not_limit_the_next_call_on_the_connection
    two_responses = lambda do |socket|
      stream_events(0).call(socket)
      socket.readpartial(65_536)
      sleep(0.5)
      socket.write(WHOLE)
    end

    serve(two_responses, stream_idle_timeout: 0.2) do |client|
      assert_equal(1, open_stream(client).count)
      assert_equal({id: "thing"}, client.request(method: :get, path: "things"))
    end
  end

  def rotating_credentials_class
    client_class do
      define_method(:auth_headers) do |**|
        @tokens ||= %w[first second].each
        {"Authorization" => " Bearer #{@tokens.next} "}
      end
    end
  end

  def sent_credentials = @sent.map { _1.headers["Authorization"] }

  def test_credentials_are_read_again_before_a_retry
    stub_statuses(500, 200)

    post(client(rotating_credentials_class))

    assert_equal(["Bearer first", "Bearer second"], sent_credentials)
  end

  def test_header_that_the_caller_set_survives_a_retry
    stub_statuses(500, 200)

    post(client(rotating_credentials_class), extra_headers: {"Authorization" => "Bearer mine"})

    assert_equal(["Bearer mine", "Bearer mine"], sent_credentials)
  end

  def test_header_that_the_caller_removed_stays_removed_on_a_retry
    stub_statuses(500, 200)

    post(client(rotating_credentials_class), extra_headers: {"authorization" => nil})

    assert_equal([nil, nil], sent_credentials)
  end

  def test_credentials_stay_dropped_after_a_cross_origin_redirect
    stub_request(:post, URL).to_return(status: 307, headers: {"location" => "http://example.com/things"})
    stub_request(:post, "http://example.com/things").to_return_json(
      {status: 500, body: {}},
      {status: 200, body: {}}
    )

    post(client(rotating_credentials_class))

    assert_equal(%w[localhost example.com example.com], @sent.map { _1.uri.host })
    assert_equal(["Bearer first", nil, nil], sent_credentials)
  end

  def test_credentials_stay_dropped_when_a_middleware_clears_the_metadata
    stub_request(:post, URL).to_return(status: 307, headers: {"location" => "http://example.com/things"})
    stub_request(:post, "http://example.com/things").to_return_json(
      {status: 500, body: {}},
      {status: 200, body: {}}
    )
    clear = ->(req, nxt) { nxt.call(req.tap { _1.metadata.clear }) }

    post(client(rotating_credentials_class, middleware: clear))

    assert_equal(["Bearer first", nil, nil], sent_credentials)
  end

  def send_again(req, nxt)
    res = nxt.call(req)
    res.status == 200 ? RetryControl.of(req).send_with_retries(req, nxt) : res
  end

  def test_credentials_are_read_again_for_a_request_from_a_middleware
    stub_statuses(200)

    post(client(rotating_credentials_class, middleware: method(:send_again)))

    assert_equal(["Bearer first", "Bearer second"], sent_credentials)
  end

  def test_request_from_a_middleware_keeps_the_credentials_of_another_middleware
    stub_statuses(200, 500, 200)
    klass = client_class { define_method(:auth_headers) { |**| {"Authorization" => nil} } }
    authenticate = lambda do |req, nxt|
      nxt.call(req.with(headers: {**req.headers, "authorization" => "Bearer mine"}))
    end

    post(client(klass, middleware: [authenticate, method(:send_again)]))

    assert_equal(["Bearer mine"] * 3, sent_credentials)
  end

  def test_request_from_a_middleware_has_no_credentials_after_a_cross_origin_redirect
    stub_request(:post, URL).to_return(status: 307, headers: {"location" => "http://example.com/things"})
    stub_request(:post, "http://example.com/things")
      .to_return_json({status: 200, body: {}}, {status: 500, body: {}}, {status: 200, body: {}})
    tokens = [nil, "late", "late"].each
    klass = client_class { define_method(:auth_headers) { |**| {"Authorization" => tokens.next}.compact } }

    post(client(klass, middleware: method(:send_again)))

    assert_equal([nil] * 4, sent_credentials)
  end

  def test_no_header_that_authenticates_follows_a_cross_origin_redirect
    stub_request(:post, URL).to_return(status: 307, headers: {"location" => "http://example.com/things"})
    stub_request(:post, "http://example.com/things").to_return_json(status: 200, body: {})
    names = %w[authorization]
    klass = client_class { define_method(:auth_headers) { |**| names.to_h { [_1, "secret"] } } }

    post(client(klass))

    # WebMock records a `_` in a header's name as a `-`.
    recorded = names.map { _1.tr("_", "-") }
    first, redirected = @sent.map { |request| request.headers.keys.map(&:downcase) }
    assert_equal(recorded, recorded & first)
    assert_empty(recorded & redirected)
  end
end
