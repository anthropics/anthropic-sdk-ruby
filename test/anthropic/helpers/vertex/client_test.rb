# frozen_string_literal: true

require_relative "../../test_helper"
require_relative "../support/platform_client_env"
require_relative "../support/platform_client_timeout"
require "googleauth"

class Anthropic::Test::VertexClientTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API
  include Anthropic::Test::PlatformClientEnv
  include Anthropic::Test::PlatformClientTimeout

  i_suck_and_my_tests_are_order_dependent!

  PLATFORM_ENV_KEYS = %w[
    CLOUD_ML_REGION
    ANTHROPIC_VERTEX_PROJECT_ID
    ANTHROPIC_VERTEX_BASE_URL
  ].freeze

  def before_all
    super
    WebMock.enable!
  end

  def after_all
    WebMock.disable!
    super
  end

  def teardown
    WebMock.reset!
    super
  end

  # Pin the credential env so the client doesn't auto-discover ambient
  # Anthropic credentials (OAuth profiles add an `authorization` header, which
  # would short-circuit Vertex's Google-auth path and change the wire bytes).
  def with_static_api_key(&blk) = with_env("ANTHROPIC_API_KEY" => "test-anthropic-api-key", &blk)

  def make_api_request(url:, body:, method: :post, headers: {}, stream: nil)
    Anthropic::APIRequest.new(
      method: method,
      url: URI.parse(url),
      headers: headers,
      body: body,
      stream: stream,
      cast_to: Anthropic::Models::Message,
      unwrap: nil,
      options: {},
      retry_count: 0,
      metadata: {}
    )
  end

  def test_global_region_base_url
    client = Anthropic::VertexClient.new(region: "global", project_id: "test-project")
    assert_equal("https://aiplatform.googleapis.com/v1", client.base_url.to_s)
  end

  def test_us_region_base_url
    client = Anthropic::VertexClient.new(region: "us", project_id: "test-project")
    assert_equal("https://aiplatform.us.rep.googleapis.com/v1", client.base_url.to_s)
  end

  def test_eu_region_base_url
    client = Anthropic::VertexClient.new(region: "eu", project_id: "test-project")
    assert_equal("https://aiplatform.eu.rep.googleapis.com/v1", client.base_url.to_s)
  end

  def test_regional_base_url
    client = Anthropic::VertexClient.new(region: "us-central1", project_id: "test-project")
    assert_equal("https://us-central1-aiplatform.googleapis.com/v1", client.base_url.to_s)

    client = Anthropic::VertexClient.new(region: "europe-west1", project_id: "test-project")
    assert_equal("https://europe-west1-aiplatform.googleapis.com/v1", client.base_url.to_s)

    client = Anthropic::VertexClient.new(region: "asia-southeast1", project_id: "test-project")
    assert_equal("https://asia-southeast1-aiplatform.googleapis.com/v1", client.base_url.to_s)
  end

  def test_env_var_base_url_override
    ENV["ANTHROPIC_VERTEX_BASE_URL"] = "https://custom-endpoint.googleapis.com/v1"
    client = Anthropic::VertexClient.new(region: "global", project_id: "test-project")
    assert_equal("https://custom-endpoint.googleapis.com/v1", client.base_url.to_s)
  end

  def test_empty_base_url_derives_from_region
    original_env = ENV["ANTHROPIC_VERTEX_BASE_URL"]
    ENV["ANTHROPIC_VERTEX_BASE_URL"] = ""

    begin
      client = Anthropic::VertexClient.new(region: "us-east5", project_id: "test-project")
      assert_equal("https://us-east5-aiplatform.googleapis.com/v1", client.base_url.to_s)

      client = Anthropic::VertexClient.new(region: "us-east5", project_id: "test-project", base_url: "")
      assert_equal("https://us-east5-aiplatform.googleapis.com/v1", client.base_url.to_s)
    ensure
      if original_env
        ENV["ANTHROPIC_VERTEX_BASE_URL"] = original_env
      else
        ENV.delete("ANTHROPIC_VERTEX_BASE_URL")
      end
    end
  end

  def test_adapt_request_rewrites_messages_request
    model = "claude-3-5-haiku@20241022"
    body = {
      max_tokens: 1024,
      messages: [{role: "user", content: "Hello, Claude"}.freeze].freeze,
      model: model
    }.freeze

    project = "stock-data-1111111"
    region = "us-east5"
    client = Anthropic::VertexClient.new(region: region, project_id: project)
    req = make_api_request(
      url: "https://#{region}-aiplatform.googleapis.com/v1/v1/messages",
      body: body,
      headers: {}.freeze
    )
    req.url.freeze

    # a regression that mutates `req` (or anything reachable from it — including
    # nested body values) raises FrozenError here, not just a value-equality
    # miss below
    adapted = client.send(:adapt_request, req)

    assert_equal(
      "/v1/projects/#{project}/locations/#{region}/publishers/anthropic/models/#{model}:rawPredict",
      adapted.url.path
    )
    assert_nil(adapted.url.query)
    assert_equal(
      {
        max_tokens: 1024,
        messages: [{role: "user", content: "Hello, Claude"}]
      },
      adapted.body
    )

    assert_equal(model, body[:model])
    assert_equal("/v1/v1/messages", req.url.path)
  end

  def test_adapt_request_percent_encodes_model
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    models = {
      "claude-sonnet-4-5@20250929" => "claude-sonnet-4-5@20250929",
      "../../x" => "..%2F..%2Fx",
      "a;b" => "a%3Bb",
      "...;x" => "...%3Bx",
      # with the specifier these are not dot segments
      "." => ".",
      ".." => ".."
    }

    ["", "?beta=true"].each do |query|
      models.each do |model, encoded|
        req = make_api_request(
          url: "https://us-east5-aiplatform.googleapis.com/v1/v1/messages#{query}",
          body: {model: model}
        )

        assert_equal(
          "/v1/projects/proj/locations/us-east5/publishers/anthropic/models/#{encoded}:rawPredict",
          client.send(:adapt_request, req).url.path
        )
      end
    end
  end

  def test_adapt_request_percent_encodes_project_and_region
    base = "https://h/v1"
    cases = [
      ["my-proj-123", "us-east5", "projects/my-proj-123/locations/us-east5"],
      ["example.com:my-proj", "global", "projects/example.com:my-proj/locations/global"],
      ["a/../b", "us/east5", "projects/a%2F..%2Fb/locations/us%2Feast5"],
      ["..x;y", "x;..", "projects/..x;y/locations/x;.."]
    ]

    cases.each do |project, region, prefix|
      client = Anthropic::VertexClient.new(region: region, project_id: project, base_url: base)
      create = make_api_request(url: "#{base}/v1/messages", body: {model: "claude-sonnet-4-5@20250929"})
      count_tokens = make_api_request(url: "#{base}/v1/messages/count_tokens", body: {})

      assert_equal(
        "/v1/#{prefix}/publishers/anthropic/models/claude-sonnet-4-5@20250929:rawPredict",
        client.send(:adapt_request, create).url.path
      )
      assert_equal(
        "/v1/#{prefix}/publishers/anthropic/models/count-tokens:rawPredict",
        client.send(:adapt_request, count_tokens).url.path
      )
    end
  end

  def test_semicolon_in_project_and_region_is_sent_as_it_is
    stub_request(:post, %r{\Ahttps://h/v1/}).to_return_json(status: 200, body: {})
    # WebMock normalizes the URLs it matches and reports.
    sent = []
    capture = ->(req, nxt) { nxt.call(req).tap { sent << _1.request.url.to_s } }
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}], model: "m"}
    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |h| h.merge("authorization" => "Bearer tok") }
    end

    Google::Auth.stub(:get_application_default, creds) do
      client = Anthropic::VertexClient.new(
        region: "a;b",
        project_id: "a;b",
        base_url: "https://h/v1",
        middleware: capture
      )
      client.messages.create(**params)
      client.messages.count_tokens(**params.except(:max_tokens))
    end

    models = "https://h/v1/projects/a;b/locations/a;b/publishers/anthropic/models"
    assert_equal(["#{models}/m:rawPredict", "#{models}/count-tokens:rawPredict"], sent)
    assert_requested(:post, /./, times: 2)
  end

  def test_semicolon_in_model_is_sent_percent_encoded
    stub_request(:post, %r{\Ahttps://h/v1/}).to_return_json(status: 200, body: {})
    # WebMock normalizes the URLs it matches and reports.
    sent = []
    capture = ->(req, nxt) { nxt.call(req).tap { sent << _1.request.url.to_s } }
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}]}
    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |h| h.merge("authorization" => "Bearer tok") }
    end
    models = {
      "a;b" => "a%3Bb",
      "a;b;c" => "a%3Bb%3Bc",
      "a;" => "a%3B",
      "...;x" => "...%3Bx",
      "..x;y" => "..x%3By",
      "x;.." => "x%3B..",
      "m:otherVerb;x" => "m:otherVerb%3Bx",
      "a%3Bb" => "a%253Bb",
      "." => ".",
      ".." => "..",
      "../../x" => "..%2F..%2Fx",
      "claude-sonnet-4-5@20250929" => "claude-sonnet-4-5@20250929"
    }

    Google::Auth.stub(:get_application_default, creds) do
      client = Anthropic::VertexClient.new(
        region: "a;b",
        project_id: "c;d",
        base_url: "https://h/v1",
        middleware: capture
      )
      models.each do |model, encoded|
        [
          [-> { client.messages.create(model: model, **params) }, "rawPredict"],
          [-> { client.beta.messages.create(model: model, **params) }, "rawPredict"],
          [-> { client.messages.stream(model: model, **params).close }, "streamRawPredict"],
          [-> { client.messages.stream_raw(model: model, **params).close }, "streamRawPredict"],
          [-> { client.beta.messages.stream(model: model, **params).close }, "streamRawPredict"]
        ].each do |call, specifier|
          sent.clear
          call.call

          assert_equal(
            ["https://h/v1/projects/c;d/locations/a;b/publishers/anthropic/models/#{encoded}:#{specifier}"],
            sent
          )
        end
      end
    end
  end

  def test_dot_segment_or_empty_project_or_region_raises_before_sending
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}], model: "m"}
    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |h| h.merge("authorization" => "Bearer tok") }
    end
    problems = %w[. .. .;x ..;x].to_h { [_1, "has the dot segment #{_1.inspect}"] }.merge(
      ";x" => "has an empty path parameter"
    )

    # with auth stubbed, a request that is not refused reaches WebMock, whatever credentials the machine has
    Google::Auth.stub(:get_application_default, creds) do
      problems.each do |value, problem|
        [{project_id: value, region: "us-east5"}, {project_id: "proj", region: value}].each do |given|
          client = Anthropic::VertexClient.new(base_url: "https://h/v1", **given)
          [
            -> { client.messages.create(**params) },
            -> { client.beta.messages.create(**params) },
            -> { client.messages.count_tokens(**params.except(:max_tokens)) }
          ].each do |call|
            err = assert_raises(ArgumentError, given.inspect, &call)
            assert_includes(err.message, "#{problem}, which would send it to a different URL")
          end
        end
      end
    end
    assert_not_requested(:any, /./)
  end

  def test_empty_or_dot_segment_model_raises_before_sending
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}]}
    models = "projects/proj/locations/us-east5/publishers/anthropic/models"
    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |h| h.merge("authorization" => "Bearer tok") }
    end
    empty = [{model: ""}, {model: nil}, {}, {model: ";x"}, {model: ";"}, {model: ";a=b"}]
    problems = empty.to_h { [_1, "an empty path parameter"] }.merge(
      %w[..;x .;x ..; .;a=b].to_h { [{model: _1}, "the dot segment #{_1.inspect}"] }
    )

    # with auth stubbed, a request that is not refused reaches WebMock, whatever credentials the machine has
    Google::Auth.stub(:get_application_default, creds) do
      client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj", base_url: "https://h/v1")
      problems.each do |given, problem|
        model = given[:model]
        [
          [-> { client.messages.create(**given, **params) }, "rawPredict"],
          [-> { client.beta.messages.create(**given, **params) }, "rawPredict"],
          [-> { client.messages.stream(**given, **params) }, "streamRawPredict"],
          [-> { client.messages.stream_raw(**given, **params) }, "streamRawPredict"]
        ].each do |call, specifier|
          err = assert_raises(ArgumentError, &call)
          assert_equal(
            "The request was not sent: path \"#{models}/#{model}:#{specifier}\" has #{problem}, " \
            "which would send it to a different URL",
            err.message
          )
        end
      end
    end
    assert_not_requested(:any, /./)
  end

  def test_adapt_request_moves_version_header_into_body
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    req = make_api_request(
      url: "https://us-east5-aiplatform.googleapis.com/v1/v1/messages",
      body: {model: "m"},
      headers: {"anthropic-version" => "2030-01-01", "x-other" => "1"}.freeze
    )

    adapted = client.send(:adapt_request, req)

    assert_equal({anthropic_version: "2030-01-01"}, adapted.body)
    assert_equal({"x-other" => "1"}, adapted.headers)
  end

  def test_adapt_request_keeps_body_version_over_header
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    req = make_api_request(
      url: "https://us-east5-aiplatform.googleapis.com/v1/v1/messages",
      body: {model: "m", anthropic_version: "2030-01-02"},
      headers: {"anthropic-version" => "2030-01-01"}.freeze
    )

    adapted = client.send(:adapt_request, req)

    assert_equal({anthropic_version: "2030-01-02"}, adapted.body)
    assert_empty(adapted.headers)
  end

  def test_adapt_request_for_beta
    model = "claude-3-5-sonnet-v2@20241022"
    tools = [
      {
        type: "computer_20241022",
        name: "computer",
        display_width_px: 1024,
        display_height_px: 768,
        display_number: 1
      },
      {
        type: "text_editor_20241022",
        name: "str_replace_editor"
      },
      {
        type: "bash_20241022",
        name: "bash"
      }
    ]
    body = {
      max_tokens: 1024,
      messages: [{role: "user", content: "Save a picture of a cat to my desktop."}],
      model: model,
      tools: tools,
      "anthropic-beta": ["computer-use-2025-01-24"]
    }

    project = "stock-data-1111111"
    region = "us-east5"
    client = Anthropic::VertexClient.new(region: region, project_id: project)
    req = make_api_request(
      url: "https://#{region}-aiplatform.googleapis.com/v1/v1/messages?beta=true",
      body: body
    )

    adapted = client.send(:adapt_request, req)

    assert_equal(
      "/v1/projects/#{project}/locations/#{region}/publishers/anthropic/models/#{model}:rawPredict",
      adapted.url.path
    )
    assert_nil(adapted.url.query)
    assert_equal(
      {
        max_tokens: 1024,
        messages: [{role: "user", content: "Save a picture of a cat to my desktop."}],
        tools: tools
      },
      adapted.body
    )
    assert_equal({"anthropic-beta" => "computer-use-2025-01-24"}, adapted.headers)
    assert_equal({}, req.headers)
  end

  def test_adapt_request_streaming_keeps_stream_in_body
    body = {max_tokens: 1024, messages: [], model: "m", stream: true}
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    req = make_api_request(
      url: "https://us-east5-aiplatform.googleapis.com/v1/v1/messages",
      body: body
    )

    adapted = client.send(:adapt_request, req)

    assert(adapted.url.path.end_with?("models/m:streamRawPredict"))
    assert(adapted.body[:stream])
  end

  def test_adapt_request_rewrites_count_tokens
    body = {messages: [], model: "m"}
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    req = make_api_request(
      url: "https://us-east5-aiplatform.googleapis.com/v1/v1/messages/count_tokens?beta=true",
      body: body
    )

    adapted = client.send(:adapt_request, req)

    assert_equal(
      "/v1/projects/proj/locations/us-east5/publishers/anthropic/models/count-tokens:rawPredict",
      adapted.url.path
    )
    assert_nil(adapted.url.query)
  end

  def test_retry_adapt_tolerates_frozen_req_members
    region = "us-east5"
    project = "proj"
    uri = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
          "publishers/anthropic/models/m:rawPredict"
    stub_request(:post, uri).to_return_json(
      {status: 500, body: {}},
      {status: 500, body: {}},
      {status: 200, body: {}}
    )

    snapshot = nil
    probe = lambda do |req, nxt|
      assert(req.headers.frozen? && req.url.frozen?)
      snapshot ||= Marshal.dump(req.body)
      assert_equal(snapshot, Marshal.dump(req.body))
      nxt.call(req)
    end

    Thread.current.thread_variable_set(:mock_sleep, [])
    client = Anthropic::VertexClient.new(
      region: region,
      project_id: project,
      max_retries: 2,
      middleware: [probe]
    )
    client.messages.create(
      max_tokens: 1024,
      messages: [{content: "hi", role: :user}],
      model: :m,
      request_options: {extra_headers: {"authorization" => "Bearer fake-token"}}
    )

    assert_requested(:post, uri, times: 3)
  ensure
    Thread.current.thread_variable_set(:mock_sleep, nil)
  end

  def test_stream_error_event_url_is_provider_path
    uri = "https://us-east5-aiplatform.googleapis.com/v1/projects/proj/locations/us-east5/" \
          "publishers/anthropic/models/m:streamRawPredict"
    stub_request(:post, uri).to_return(
      headers: {"content-type" => "text/event-stream"},
      body: "event: error\ndata: {}\n\n"
    )
    stream = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj").messages.stream_raw(
      max_tokens: 1024,
      messages: [{content: "hi", role: :user}],
      model: :m,
      request_options: {extra_headers: {"authorization" => "Bearer fake-token"}}
    )

    err = assert_raises(Anthropic::Errors::APIStatusError) { stream.to_a }

    assert_equal(uri, err.url.to_s)
  end

  # Auth runs in the provider middleware: each `nxt.call` (e.g. a
  # middleware-initiated re-issue) re-fetches a token, mirroring the Bedrock
  # SigV4 placement — and the deep-frozen headers a user middleware saw must
  # reach the auth step without raising.
  def test_auth_applies_per_attempt_with_frozen_headers
    region = "us-east5"
    project = "proj"
    base = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
           "publishers/anthropic/models"
    stub_request(:post, "#{base}/m:rawPredict").to_return_json(
      {status: 500, body: {}},
      {status: 200, body: {}}
    )

    # Mirror googleauth's `BaseClient#apply`: it `clone`s (which preserves
    # frozen state) then writes via `[]=`. Using `merge` here would mask the
    # FrozenError regression where the deep-frozen middleware headers reach
    # the auth step unthawed.
    auth_calls = 0
    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) do |h|
        auth_calls += 1
        copy = h.clone
        copy["authorization"] = "Bearer tok-#{auth_calls}"
        copy
      end
    end

    Thread.current.thread_variable_set(:mock_sleep, [])
    with_static_api_key do
      client = Anthropic::VertexClient.new(
        region: region,
        project_id: project,
        max_retries: 1,
        middleware: [->(req, nxt) { nxt.call(req) }]
      )
      Google::Auth.stub(:get_application_default, creds) do
        client.messages.create(
          max_tokens: 1024, messages: [{content: "hi", role: :user}], model: "m"
        )
      end
    end

    assert_equal(2, auth_calls)
    assert_requested(:post, "#{base}/m:rawPredict", times: 2)
  ensure
    Thread.current.thread_variable_set(:mock_sleep, nil)
  end

  def test_dropped_token_request_raises_connection_error
    Thread.current.thread_variable_set(:mock_sleep, [])
    stub_request(:post, "https://oauth2.googleapis.com/token").to_raise(Errno::ECONNRESET)
    creds = Google::Auth::UserRefreshCredentials.new(
      client_id: "client-id",
      client_secret: "client-secret",
      refresh_token: "refresh-token",
      scope: ["https://www.googleapis.com/auth/cloud-platform"]
    )

    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj", max_retries: 0)
    error = Google::Auth.stub(:get_application_default, creds) do
      assert_raises(Anthropic::Errors::APIConnectionError) do
        client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: "m")
      end
    end
    assert_kind_of(Signet::AuthorizationError, error.cause)
  ensure
    Thread.current.thread_variable_set(:mock_sleep, nil)
  end

  # Regression: `follow_redirect` strips `authorization` on a cross-origin hop,
  # but provider middleware runs per attempt — without the
  # `:cross_origin_redirect` sentinel, `apply_google_auth` would re-add the
  # bearer token on the redirected leg and leak it to the new origin.
  def test_cross_origin_redirect_does_not_reapply_auth
    region = "us-east5"
    project = "proj"
    base = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
           "publishers/anthropic/models"
    target = "https://other.example.com/redirected"
    stub_request(:post, "#{base}/m:rawPredict").to_return(status: 307, headers: {"location" => target})
    stub_request(:post, target).to_return_json(status: 200, body: {})

    creds = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |h| h.merge("authorization" => "Bearer leaked") }
    end

    with_static_api_key do
      client = Anthropic::VertexClient.new(region: region, project_id: project, max_retries: 0)
      Google::Auth.stub(:get_application_default, creds) do
        client.messages.create(max_tokens: 1, messages: [{content: "hi", role: :user}], model: "m")
      end
    end

    assert_requested(:post, "#{base}/m:rawPredict") do |req|
      assert_equal("Bearer leaked", req.headers["Authorization"])
    end
    assert_requested(:post, target) do |req|
      assert_nil(req.headers["Authorization"])
    end
  end

  # Locks the no-middleware Vertex path to pre-middleware wire behaviour: with
  # an empty chain, the rawPredict URL, body (`anthropic_version` set, `:model`
  # dropped), and stable header set must be exactly what the SDK produced
  # before `build_request → adapt_request`. Guards the zero-middleware path
  # every existing Vertex SDK user is on.
  def test_empty_chain_wire_bytes_regression
    region = "us-east5"
    project = "proj"
    uri = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
          "publishers/anthropic/models/claude-3-5-haiku@20241022:rawPredict"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    with_static_api_key do
      Anthropic::VertexClient.new(region: region, project_id: project, middleware: nil).messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: "claude-3-5-haiku@20241022",
        request_options: {extra_headers: {"authorization" => "Bearer fake-token"}}
      )
    end

    fixture_body = {
      "max_tokens" => 1024,
      "messages" => [{"content" => "Hello, world", "role" => "user"}]
    }
    volatile = %w[
      User-Agent
      X-Stainless-Arch
      X-Stainless-Os
      X-Stainless-Runtime
      X-Stainless-Runtime-Version
      X-Stainless-Package-Version
      X-Stainless-Timeout
      Accept-Encoding
      Host
      Content-Length
    ]

    assert_requested(:post, uri, times: 1) do |req|
      body = JSON.parse(req.body)
      assert_match(/\A\d{4}-\d{2}-\d{2}\z/, body.delete("anthropic_version"))
      assert_equal(fixture_body, body)
      assert_equal(
        {
          "Accept" => "application/json",
          "Authorization" => "Bearer fake-token",
          "Content-Type" => "application/json",
          "X-Stainless-Lang" => "ruby",
          "X-Stainless-Retry-Count" => "0"
        },
        req.headers.except(*volatile)
      )
    end
  end

  def test_middleware_sees_canonical_request
    region = "us-east5"
    project = "proj"
    uri = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
          "publishers/anthropic/models/claude-3-7-sonnet-latest:rawPredict"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    seen = nil
    mw = lambda do |req, nxt|
      seen = req
      nxt.call(req)
    end

    client = Anthropic::VertexClient.new(region: region, project_id: project, middleware: [mw])
    client.messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: :"claude-3-7-sonnet-latest",
      request_options: {extra_headers: {"authorization" => "Bearer fake-token"}}
    )

    assert_equal(:"claude-3-7-sonnet-latest", seen.body[:model])
    assert(seen.url.path.end_with?("/v1/messages"))
    assert_requested(:post, uri, times: 1) do |req|
      refute(JSON.parse(req.body).key?("model"))
    end
  end

  def test_batches_routes_fail_fast
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    err = assert_raises(NotImplementedError) { client.messages.batches.retrieve("msgbatch_123") }
    assert_match(/Batch API is not supported/, err.message)
    assert_not_requested(:any, /./)
  end

  # A request that names no SDK method goes out, also to an endpoint that the platform lacks.
  def test_raw_requests_are_always_sent
    stub_request(:any, /./).to_return_json(status: 200, body: {})
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    options = {extra_headers: {"authorization" => "Bearer fake-token"}}
    %w[
      v1/messages/batches
      v1/organizations/me
      v1/user_profiles
      v1/widgets
    ].each do |path|
      [path, "/#{path}"].each { assert_empty(client.request(method: :get, path: _1, options: options)) }
      assert_requested(:get, "https://us-east5-aiplatform.googleapis.com/#{path}", times: 2)
    end
  end

  def test_files_raises_not_implemented
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    assert_raises(NotImplementedError) { client.files }
  end

  def test_skills_raises_not_implemented
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    assert_raises(NotImplementedError) { client.skills }
  end

  def test_user_profiles_raises_not_implemented
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    err = assert_raises(NotImplementedError) { client.user_profiles }
    assert_equal("Managing user profiles is not supported on Vertex.", err.message)
  end

  def test_beta_user_profiles_raise_before_sending
    profiles = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj").beta.user_profiles
    [
      -> { profiles.create },
      -> { profiles.retrieve("uprof_test") },
      -> { profiles.list },
      -> { profiles.create_enrollment_url("uprof_test") },
      -> { profiles.action_urls.create("uprof_test", action: {type: :enroll_end_user}) }
    ].each do |call|
      err = assert_raises(NotImplementedError, &call)
      assert_equal("Managing user profiles is not supported on Vertex.", err.message)
    end
  end

  def test_organization_routes_raise_before_sending
    client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
    [
      -> { client.organization.users.list },
      -> { client.beta.organization.providers.google.projects.data_controls.retrieve("123") }
    ].each do |call|
      err = assert_raises(NotImplementedError, &call)
      assert_equal("Managing an organization is not supported on Vertex.", err.message)
    end
    assert_not_requested(:any, /./)
  end

  def test_messages_send_the_user_profile_id_header
    base = "https://us-east5-aiplatform.googleapis.com/v1/projects/proj/locations/us-east5/" \
           "publishers/anthropic/models"
    create_url = "#{base}/m:rawPredict"
    count_tokens_url = "#{base}/count-tokens:rawPredict"
    stub_request(:post, create_url).to_return_json(status: 200, body: {})
    stub_request(:post, count_tokens_url).to_return_json(status: 200, body: {})

    credentials = Object.new.tap do |c|
      c.define_singleton_method(:apply) { |headers| headers.merge("authorization" => "Bearer token") }
    end
    params = {messages: [{role: "user", content: "hi"}], model: "m", user_profile_id: "uprof_test"}

    Google::Auth.stub(:get_application_default, credentials) do
      client = Anthropic::VertexClient.new(region: "us-east5", project_id: "proj")
      client.messages.create(max_tokens: 16, **params)
      client.beta.messages.create(max_tokens: 16, **params)
      client.messages.count_tokens(**params)
    end

    assert_requested(:post, create_url, times: 2) do |req|
      assert_equal("uprof_test", req.headers["Anthropic-User-Profile-Id"])
      refute_includes(JSON.parse(req.body).keys, "user_profile_id")
    end
    assert_requested(:post, count_tokens_url, times: 1) do |req|
      assert_equal("uprof_test", req.headers["Anthropic-User-Profile-Id"])
      refute_includes(JSON.parse(req.body).keys, "user_profile_id")
    end
  end

  def test_long_request_check_applies_unless_timeout_is_passed
    uri = "https://us-east5-aiplatform.googleapis.com/v1/projects/proj/locations/us-east5/" \
          "publishers/anthropic/models/m:rawPredict"
    creds = Object.new
    creds.define_singleton_method(:apply) { _1.merge("authorization" => "Bearer tok") }

    Google::Auth.stub(:get_application_default, creds) do
      assert_long_request_check_unless_timeout_passed(uri) do |kw|
        Anthropic::VertexClient.new(region: "us-east5", project_id: "proj", **kw)
      end
    end
  end

  # The 1p config store (`~/.config/anthropic`, `ANTHROPIC_CONFIG_DIR`) must
  # never leak into requests to a third-party platform: no store-derived
  # `anthropic-workspace-id` header, no OAuth beta header, no store bearer.
  def test_does_not_consult_1p_config_store
    with_fake_config_store do
      region = "us-east5"
      project = "proj"
      uri = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
            "publishers/anthropic/models/m:rawPredict"
      stub_request(:post, uri).to_return_json({status: 200, body: {}})

      client = Anthropic::VertexClient.new(region: region, project_id: project)
      assert_nil(client.credentials)
      assert_nil(client.token_cache)

      client.messages.create(
        max_tokens: 1024,
        messages: [{content: "hi", role: :user}],
        model: :m,
        request_options: {extra_headers: {"authorization" => "Bearer static-access-token"}}
      )

      assert_requested(:post, uri, times: 1) do |req|
        headers = req.headers.transform_keys(&:downcase)
        refute(headers.key?("anthropic-workspace-id"))
        assert_equal("Bearer static-access-token", headers["authorization"])
        refute_equal(Anthropic::Credentials::OAUTH_API_BETA_HEADER, headers["anthropic-beta"])
        true
      end
    end
  end

  # Ambient first-party env keys must not fold in either — platform clients
  # accept no first-party credential, consistent with the Bedrock client.
  def test_does_not_fold_env_static_keys
    with_env("ANTHROPIC_API_KEY" => "env-api-key", "ANTHROPIC_AUTH_TOKEN" => "env-auth-token") do
      region = "us-east5"
      project = "proj"
      uri = "https://#{region}-aiplatform.googleapis.com/v1/projects/#{project}/locations/#{region}/" \
            "publishers/anthropic/models/m:rawPredict"
      stub_request(:post, uri).to_return_json({status: 200, body: {}})

      client = Anthropic::VertexClient.new(region: region, project_id: project)
      assert_nil(client.api_key)
      assert_nil(client.auth_token)
      client.messages.create(
        max_tokens: 1024,
        messages: [{content: "hi", role: :user}],
        model: :m,
        request_options: {extra_headers: {"authorization" => "Bearer static-access-token"}}
      )

      assert_requested(:post, uri, times: 1) do |req|
        headers = req.headers.transform_keys(&:downcase)
        refute(headers.key?("x-api-key"))
        assert_equal("Bearer static-access-token", headers["authorization"])
        true
      end
    end
  end
end
