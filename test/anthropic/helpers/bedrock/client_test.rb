# frozen_string_literal: true

require_relative "../../test_helper"
require_relative "../support/platform_client_timeout"
require "aws-sdk-core"

class Anthropic::Test::BedrockClientTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API
  include Anthropic::Test::PlatformClientTimeout

  def before_all
    super
    WebMock.enable!
  end

  def after_all
    WebMock.disable!
    super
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

  # `api_key:` skips AWS-SDK credential resolution — adapt_request needs neither.
  def make_client(**kw)
    Anthropic::BedrockClient.new(aws_region: "us-east-1", api_key: "test-api-key", **kw)
  end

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

  COUNT_TOKENS_URI = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/count-tokens"
  COUNT_TOKENS_PARAMS = {messages: [{role: :user, content: "hi"}], model: :m}.freeze

  def make_signing_client(**kw)
    Anthropic::BedrockClient.new(aws_region: "us-east-1", aws_access_key: "ak", aws_secret_key: "sk", **kw)
  end

  # The Messages body that a CountTokens request body wraps.
  def count_tokens_input(json)
    outer = JSON.parse(json)
    encoded = outer.dig("input", "invokeModel", "body")
    assert_equal({"input" => {"invokeModel" => {"body" => encoded}}}, outer)
    JSON.parse(Base64.strict_decode64(encoded), allow_duplicate_key: false)
  end

  # The `authorization` header that signing `request` again gives, over the headers it says it signed.
  def authorization_of(request)
    headers = request.headers.transform_keys(&:downcase)
    signer = Aws::Sigv4::Signer.new(
      service: "bedrock",
      region: "us-east-1",
      access_key_id: "ak",
      secret_access_key: "sk"
    )
    signer.sign_request(
      http_method: request.method.to_s.upcase,
      url: request.uri.to_s,
      headers: headers.slice(*headers.fetch("authorization")[/SignedHeaders=([^,]+)/, 1].split(";")),
      body: request.body
    ).headers.fetch("authorization")
  end

  def test_adapt_request_rewrites_messages_request
    body = {
      max_tokens: 1024,
      messages: [{role: "user", content: "Hello, Claude"}],
      model: "us.anthropic.claude-3-5-haiku-20241022-v1:0"
    }
    req = make_api_request(
      url: "https://bedrock-runtime.us-east-1.amazonaws.com/v1/messages",
      body: body
    )

    adapted = make_client.send(:adapt_request, req)

    assert_equal("/model/us.anthropic.claude-3-5-haiku-20241022-v1:0/invoke", adapted.url.path)
    assert_nil(adapted.url.query)
    assert_equal(
      {
        max_tokens: 1024,
        messages: [{role: "user", content: "Hello, Claude"}]
      },
      adapted.body
    )
  end

  def test_model_is_sent_as_one_encoded_path_segment
    base = "https://bedrock-runtime.us-east-1.amazonaws.com"
    stub_request(:post, %r{\A#{Regexp.escape(base)}/model/}).to_return_json(status: 200, body: {})
    # WebMock normalizes the URLs it matches and reports.
    sent = nil
    capture = ->(req, nxt) { nxt.call(req).tap { sent = _1.request.url.to_s } }
    params = {
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      request_options: {middleware: capture}
    }
    count_params = params.except(:max_tokens)
    arn = "arn:aws:bedrock:us-east-1:123456789012:inference-profile"
    profile = "us.anthropic.claude-sonnet-4-5-20250929-v1:0"
    models = {
      "anthropic.claude-sonnet-4-5-20250929-v1:0" => "anthropic.claude-sonnet-4-5-20250929-v1:0",
      "#{arn}/#{profile}" => "#{arn}%2F#{profile}",
      "a b" => "a%20b",
      "a+b" => "a+b",
      "a;b" => "a;b",
      "...;x" => "...;x",
      "..x;y" => "..x;y",
      "x;.." => "x;.."
    }
    clients = [
      make_client,
      Anthropic::BedrockClient.new(aws_region: "us-east-1", aws_access_key: "ak", aws_secret_key: "sk")
    ]

    clients.product(models.to_a).each do |client, (model, encoded)|
      [
        [-> { client.messages.create(model: model, **params) }, "invoke"],
        [-> { client.beta.messages.create(model: model, **params) }, "invoke"],
        [-> { client.messages.stream_raw(model: model, **params).close }, "invoke-with-response-stream"],
        [-> { client.messages.count_tokens(model: model, **count_params) }, "count-tokens"],
        [-> { client.beta.messages.count_tokens(model: model, **count_params) }, "count-tokens"]
      ].each do |call, action|
        sent = nil
        call.call

        assert_equal("#{base}/model/#{encoded}/#{action}", sent)
      end
    end
  end

  def test_dot_segment_model_raises_before_sending
    client = make_client
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}]}
    count_params = params.except(:max_tokens)

    %w[. .. ..;x .;x ..; .;a=b].each do |model|
      [
        [-> { client.messages.create(model: model, **params) }, "invoke"],
        [-> { client.beta.messages.create(model: model, **params) }, "invoke"],
        [-> { client.messages.stream_raw(model: model, **params) }, "invoke-with-response-stream"],
        [-> { client.messages.count_tokens(model: model, **count_params) }, "count-tokens"],
        [-> { client.beta.messages.count_tokens(model: model, **count_params) }, "count-tokens"]
      ].each do |call, action|
        err = assert_raises(ArgumentError, &call)
        assert_equal(
          "The request was not sent: path \"model/#{model}/#{action}\" has the dot segment \"#{model}\", " \
          "which would send it to a different URL",
          err.message
        )
      end
    end
    assert_not_requested(:any, /./)
  end

  def test_empty_model_raises_before_sending
    client = make_client
    params = {max_tokens: 1024, messages: [{content: "Hello, world", role: :user}]}
    count_params = params.except(:max_tokens)

    [{model: ""}, {model: nil}, {}, {model: ";x"}, {model: ";"}, {model: ";a=b"}].each do |given|
      model = given[:model]
      [
        [-> { client.messages.create(**given, **params) }, "model/#{model}/invoke"],
        [-> { client.beta.messages.create(**given, **params) }, "model/#{model}/invoke"],
        [-> { client.messages.stream_raw(**given, **params) }, "model/#{model}/invoke-with-response-stream"],
        [-> { client.messages.count_tokens(**given, **count_params) }, "model/#{model}/count-tokens"],
        [-> { client.beta.messages.count_tokens(**given, **count_params) }, "model/#{model}/count-tokens"]
      ].each do |call, path|
        err = assert_raises(ArgumentError, &call)
        assert_equal(
          "The request was not sent: path #{path.inspect} has an empty path parameter, " \
          "which would send it to a different URL",
          err.message
        )
      end
    end
    assert_not_requested(:any, /./)
  end

  def test_adapt_request_drops_version_header
    headers = {"anthropic-version" => "2030-01-01", "x-other" => "1"}.freeze
    requests = [
      make_api_request(url: "https://h/v1/messages", body: {model: "m"}, headers: headers),
      make_api_request(url: "https://h/model/m/invoke", body: "raw", headers: headers)
    ]

    requests.each do |req|
      assert_equal({"x-other" => "1"}, make_client.send(:adapt_request, req).headers)
    end
  end

  def test_adapt_request_moves_version_header_into_body
    req = make_api_request(
      url: "https://h/v1/messages",
      body: {model: "m"},
      headers: {"anthropic-version" => "2030-01-01"}.freeze
    )

    assert_equal({anthropic_version: "2030-01-01"}, make_client.send(:adapt_request, req).body)
  end

  def test_adapt_request_keeps_body_version_over_header
    req = make_api_request(
      url: "https://h/v1/messages",
      body: {model: "m", anthropic_version: "2030-01-02"},
      headers: {"anthropic-version" => "2030-01-01"}.freeze
    )

    assert_equal({anthropic_version: "2030-01-02"}, make_client.send(:adapt_request, req).body)
  end

  def test_adapt_request_handles_beta_query_and_streaming
    body = {max_tokens: 1024, messages: [], model: "m", stream: true}
    req = make_api_request(
      url: "https://bedrock-runtime.us-east-1.amazonaws.com/v1/messages?beta=true",
      body: body
    )

    adapted = make_client.send(:adapt_request, req)

    assert_equal("/model/m/invoke-with-response-stream", adapted.url.path)
    assert_nil(adapted.url.query)
    refute(adapted.body.key?(:stream))
    refute(adapted.body.key?(:model))
  end

  def test_create_sends_betas_in_body_instead_of_header
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    add_beta = ->(req, nxt) { nxt.call(req.with(headers: {**req.headers, "Anthropic-Beta" => "b"})) }
    [
      [{}, []],
      [{request_options: {extra_headers: {"anthropic-beta" => "a, b,,a"}}}, ['["a","b"]']],
      [{betas: %w[a], request_options: {middleware: [add_beta]}}, ['["a","b"]']],
      [{betas: %w[a b], request_options: {extra_body: {"anthropic_beta" => [:b]}}}, ['["b","a"]']]
    ].each do |params, sent|
      stub_request(:post, uri).to_return_json(status: 200, body: {})

      make_client.beta.messages.create(max_tokens: 1, messages: [], model: "m", **params)

      assert_requested(:post, uri, times: 1) do |req|
        assert_equal(sent, req.body.scan(/"anthropic_beta":(\[.*?\])/).flatten)
        assert_nil(req.headers["Anthropic-Beta"])
      end
      WebMock.reset!
    end
  end

  def test_create_sends_user_profile_id_in_body_instead_of_header
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    make_client.messages.create(
      max_tokens: 1,
      messages: [{role: "user", content: "Hi"}],
      model: "m",
      user_profile_id: "uprof_test"
    )

    assert_requested(:post, uri, times: 1) do |req|
      assert_nil(req.headers["Anthropic-User-Profile-Id"])
      assert_equal("uprof_test", JSON.parse(req.body)["user_profile_id"])
    end
  end

  def test_create_without_user_profile_id_sends_no_body_field
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    make_client.messages.create(max_tokens: 1, messages: [{role: "user", content: "Hi"}], model: "m")

    assert_requested(:post, uri, times: 1) do |req|
      refute(JSON.parse(req.body).key?("user_profile_id"))
    end
  end

  def test_adapt_request_is_pure
    body = {max_tokens: 1024, messages: [].freeze, model: "m"}.freeze
    req = make_api_request(
      url: "https://bedrock-runtime.us-east-1.amazonaws.com/v1/messages",
      body: body,
      headers: {}.freeze
    )
    req.url.freeze

    client = make_client
    # a regression that mutates `req` (or anything reachable from it) raises
    # FrozenError here, not just a value-equality miss below
    2.times do
      adapted = client.send(:adapt_request, req)
      assert_equal("/model/m/invoke", adapted.url.path)
    end

    assert_equal("m", body[:model])
    assert_equal("/v1/messages", req.url.path)
  end

  def test_sign_aws_request_enumerator_body_signed_and_returned
    chunks = %w[hel lo]
    client = Anthropic::BedrockClient.new(
      base_url: "http://localhost",
      aws_region: "ca-west-1",
      aws_access_key: "ak",
      aws_secret_key: "sk"
    )
    out = client.send(
      :sign_aws_request,
      make_api_request(url: "http://localhost/model/m/invoke", body: chunks.each)
    )
    body = out.body
    assert_kind_of(StringIO, body)
    assert_equal("hello", body.read)
    assert_match(/^AWS4-HMAC-SHA256 /, out.headers.fetch("authorization"))
  end

  # The provider middleware is appended below ALL user middleware at dispatch
  # time — per-request entries (which run innermost among user entries) still
  # see the canonical request, not Bedrock's shape.
  def test_request_options_middleware_still_sees_canonical_request
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    seen = nil
    capture = lambda do |req, nxt|
      seen = req
      nxt.call(req)
    end
    make_client.messages.create(
      max_tokens: 1024,
      messages: [{content: "hi", role: :user}],
      model: :m,
      request_options: {middleware: capture}
    )

    assert_equal(:m, seen.body[:model])
    assert(seen.url.path.end_with?("/v1/messages"))
    assert_requested(:post, uri, times: 1)
  end

  # A provider 307 must re-send the adapted (model-less) body to the redirect
  # target: the redirect URL fails the adapt gate, so re-adapting the
  # canonical body is impossible and the prior leg's adapted body is reused.
  def test_redirect_resends_adapted_body
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    redirected = "https://bedrock-runtime.us-east-1.amazonaws.com/elsewhere"
    stub_request(:post, uri).to_return(status: 307, headers: {"location" => "/elsewhere"})
    stub_request(:post, redirected).to_return_json(status: 200, body: {})

    make_client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

    assert_requested(:post, redirected, times: 1) do |req|
      body = JSON.parse(req.body)
      refute(body.key?("model"))
      assert_match(/\A\d{4}-\d{2}-\d{2}\z/, body["anthropic_version"])
    end
  end

  # SigV4 mode: the adapted body is a signed `StringIO` the prior attempt
  # consumed — the redirect leg must rewind and re-sign it for the new URL.
  def test_redirect_resends_adapted_body_when_signed
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    redirected = "https://bedrock-runtime.us-east-1.amazonaws.com/elsewhere"
    stub_request(:post, uri).to_return(status: 307, headers: {"location" => "/elsewhere"})
    stub_request(:post, redirected).to_return_json(status: 200, body: {})

    client = Anthropic::BedrockClient.new(
      aws_region: "us-east-1",
      aws_access_key: "ak",
      aws_secret_key: "sk"
    )
    client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

    assert_requested(:post, redirected, times: 1) do |req|
      body = JSON.parse(req.body)
      refute(body.key?("model"))
      assert_equal("hi", body.dig("messages", 0, "content"))
      assert_match(/^AWS4-HMAC-SHA256 /, req.headers["Authorization"])
    end
  end

  def test_batches_routes_fail_fast
    err = assert_raises(NotImplementedError) { make_client.messages.batches.retrieve("msgbatch_123") }
    assert_match(/Batch API is not supported/, err.message)
    assert_not_requested(:any, /./)
  end

  def test_count_tokens_sends_count_tokens_request_and_returns_the_count
    stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})
    client = make_client

    {
      client.messages => Anthropic::MessageTokensCount,
      client.beta.messages => Anthropic::Beta::BetaMessageTokensCount
    }.each do |messages, type|
      count = messages.count_tokens(
        messages: [{role: :user, content: "héllo ✓"}],
        model: :m,
        system_: "Be brief",
        tools: [{name: "get_weather", input_schema: {type: "object"}}]
      )

      assert_instance_of(type, count)
      assert_equal(42, count.input_tokens)
    end

    assert_requested(:post, COUNT_TOKENS_URI, times: 2) do |req|
      input = count_tokens_input(req.body)
      assert_match(/\A\d{4}-\d{2}-\d{2}\z/, input.delete("anthropic_version"))
      assert_equal(
        {
          "max_tokens" => 1024,
          "messages" => [{"role" => "user", "content" => "héllo ✓"}],
          "system" => "Be brief",
          "tools" => [{"name" => "get_weather", "input_schema" => {"type" => "object"}}]
        },
        input
      )
      assert_equal("application/json", req.headers["Content-Type"])
      assert_nil(req.headers["Anthropic-Version"])
    end
  end

  def test_adapt_request_rewrites_count_tokens_url_like_invoke
    client = make_client
    {
      "anthropic.claude-haiku-4-5-20251001-v1:0" => "anthropic.claude-haiku-4-5-20251001-v1:0",
      "arn:aws:bedrock:us-east-1:123456789012:inference-profile/us.anthropic.claude-haiku-4-5-20251001-v1:0" =>
        "arn:aws:bedrock:us-east-1:123456789012:inference-profile%2Fus.anthropic.claude-haiku-4-5-20251001-v1:0"
    }.each do |model, escaped|
      invoke, count_tokens, beta_count_tokens =
        %w[/v1/messages /v1/messages/count_tokens /v1/messages/count_tokens?beta=true].map do |route|
          client.send(
            :adapt_request,
            make_api_request(url: "https://h/prefix#{route}", body: {model: model})
          ).url
        end

      assert_equal("https://h/prefix/model/#{escaped}/count-tokens", count_tokens.to_s)
      assert_equal("https://h/prefix/model/#{escaped}/invoke", invoke.to_s)
      assert_equal(count_tokens, beta_count_tokens)
    end
  end

  def test_adapt_request_leaves_other_count_tokens_requests_alone
    [
      make_api_request(url: "https://h/v1/messages/count_tokens", body: {model: "m"}, method: :get),
      make_api_request(url: "https://h/v1/messages/count_tokens?x=1", body: {model: "m"})
    ].each do |req|
      adapted = make_client.send(:adapt_request, req)

      assert_equal(req.url, adapted.url)
      assert_equal({model: "m"}, adapted.body)
    end
  end

  def test_adapt_request_is_pure_for_count_tokens
    body = {messages: [].freeze, model: "m", thinking: {type: :enabled, budget_tokens: 2048}.freeze}.freeze
    req = make_api_request(
      url: "https://h/v1/messages/count_tokens",
      body: body,
      headers: {"anthropic-beta" => "a-2025-01-01"}.freeze
    )
    req.url.freeze

    client = make_client
    inputs = Array.new(2) { count_tokens_input(client.send(:adapt_request, req).body.string) }

    assert_equal(
      {
        "messages" => [],
        "thinking" => {"type" => "enabled", "budget_tokens" => 2048},
        "anthropic_beta" => ["a-2025-01-01"],
        "max_tokens" => 2049
      },
      inputs.first
    )
    assert_equal(inputs.first, inputs.last)
    assert_equal("/v1/messages/count_tokens", req.url.path)
  end

  def test_count_tokens_adds_header_betas_to_the_body
    betas = %w[a-2025-01-01 b-2025-01-01]
    as_given = ["c-2025-01-01, d-2025-01-01", "a-2025-01-01"]
    combined = [*as_given, "b-2025-01-01"]
    [
      [{betas: betas}, betas],
      [{betas: betas, request_options: {extra_body: {anthropic_beta: as_given}}}, combined],
      [{betas: betas, request_options: {extra_body: {"anthropic_beta" => as_given}}}, combined],
      [{request_options: {extra_body: {anthropic_beta: "c-2025-01-01"}}}, "c-2025-01-01"]
    ].each do |params, anthropic_beta|
      stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})

      make_client.beta.messages.count_tokens(**COUNT_TOKENS_PARAMS, **params)

      assert_requested(:post, COUNT_TOKENS_URI, times: 1) do |req|
        assert_equal(anthropic_beta, count_tokens_input(req.body)["anthropic_beta"])
        assert_nil(req.headers["Anthropic-Beta"])
      end
      WebMock.reset!
    end
  end

  def test_count_tokens_defaults_max_tokens_above_the_thinking_budget
    string_keyed = {"type" => "enabled", "budget_tokens" => 2048}
    [
      [{}, 1024],
      [{thinking: {type: :adaptive}}, 1024],
      [{thinking: {type: :disabled}}, 1024],
      [{thinking: {type: :enabled, budget_tokens: 1023}}, 1024],
      [{thinking: {type: :enabled, budget_tokens: 1024}}, 1025],
      [{thinking: Anthropic::ThinkingConfigEnabled.new(budget_tokens: 2048)}, 2049],
      [{thinking: string_keyed}, 2049],
      [{request_options: {extra_body: {thinking: string_keyed}}}, 2049],
      [{request_options: {extra_body: {"thinking" => string_keyed}}}, 2049],
      [{request_options: {extra_body: {"thinking" => {type: :enabled, budget_tokens: 2048}}}}, 2049],
      [
        {
          thinking: {type: :enabled, budget_tokens: 4096},
          request_options: {extra_body: {"thinking" => string_keyed}}
        },
        2049
      ],
      [{thinking: {type: :enabled, budget_tokens: 2048}, request_options: {extra_body: {max_tokens: 7}}}, 7],
      [
        {thinking: {type: :enabled, budget_tokens: 2048}, request_options: {extra_body: {"max_tokens" => 7}}},
        7
      ],
      [{request_options: {extra_body: {max_tokens: nil}}}, 1024]
    ].each do |params, max_tokens|
      stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})

      make_client.messages.count_tokens(**COUNT_TOKENS_PARAMS, **params)

      assert_requested(:post, COUNT_TOKENS_URI, times: 1) do |req|
        assert_equal(max_tokens, count_tokens_input(req.body)["max_tokens"], params.inspect)
      end
      WebMock.reset!
    end
  end

  def test_count_tokens_version_follows_header_then_body
    header = {extra_headers: {"anthropic-version" => "2030-01-01"}}
    [
      [header, "2030-01-01"],
      [{**header, extra_body: {anthropic_version: "2030-01-02"}}, "2030-01-02"]
    ].each do |options, version|
      stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})

      make_client.messages.count_tokens(**COUNT_TOKENS_PARAMS, request_options: options)

      assert_requested(:post, COUNT_TOKENS_URI, times: 1) do |req|
        assert_equal(version, count_tokens_input(req.body)["anthropic_version"])
        assert_nil(req.headers["Anthropic-Version"])
      end
      WebMock.reset!
    end
  end

  def test_count_tokens_leaves_out_the_user_profile_id_unless_it_is_in_the_body
    client = make_client
    in_body = {request_options: {extra_body: {user_profile_id: "uprof_body"}}}
    in_string_keyed_body = {request_options: {extra_body: {"user_profile_id" => "uprof_body"}}}
    [
      [client.messages, {user_profile_id: "uprof_test"}, {}],
      [client.beta.messages, {user_profile_id: "uprof_test"}, {}],
      [client.messages, {user_profile_id: "uprof_test", **in_body}, {"user_profile_id" => "uprof_body"}],
      [client.messages, in_body, {"user_profile_id" => "uprof_body"}],
      [
        client.messages,
        {user_profile_id: "uprof_test", **in_string_keyed_body},
        {"user_profile_id" => "uprof_body"}
      ]
    ].each do |messages, params, sent|
      stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})

      messages.count_tokens(**COUNT_TOKENS_PARAMS, **params)

      assert_requested(:post, COUNT_TOKENS_URI, times: 1) do |req|
        assert_equal(sent, count_tokens_input(req.body).slice("user_profile_id"), params.inspect)
        assert_nil(req.headers["Anthropic-User-Profile-Id"])
      end
      WebMock.reset!
    end
  end

  def test_count_tokens_retry_wraps_once_with_api_key
    stub_request(:post, COUNT_TOKENS_URI)
      .to_return_json({status: 503, body: {}}, {status: 200, body: {inputTokens: 42}})

    count = make_client(max_retries: 1).messages.count_tokens(**COUNT_TOKENS_PARAMS)

    assert_equal(42, count.input_tokens)
    bodies = []
    assert_requested(:post, COUNT_TOKENS_URI, times: 2) do |req|
      bodies << req.body
      assert_equal([{"role" => "user", "content" => "hi"}], count_tokens_input(req.body)["messages"])
      assert_equal("Bearer test-api-key", req.headers.fetch("Authorization"))
      assert_empty(req.headers.keys.grep(/\AX-Amz-/i))
    end
    assert_equal(1, bodies.uniq.length)
  end

  def test_count_tokens_signs_the_wrapped_body_on_each_attempt
    stub_request(:post, COUNT_TOKENS_URI)
      .to_return_json({status: 503, body: {}}, {status: 200, body: {inputTokens: 42}})

    count = make_signing_client(max_retries: 1).messages.count_tokens(**COUNT_TOKENS_PARAMS)

    assert_equal(42, count.input_tokens)
    retry_counts = []
    assert_requested(:post, COUNT_TOKENS_URI, times: 2) do |req|
      retry_counts << req.headers.fetch("X-Stainless-Retry-Count")
      assert_equal([{"role" => "user", "content" => "hi"}], count_tokens_input(req.body)["messages"])
      assert_equal(Digest::SHA256.hexdigest(req.body), req.headers["X-Amz-Content-Sha256"])
      assert_equal(authorization_of(req), req.headers.fetch("Authorization"))
    end
    assert_equal(%w[0 1], retry_counts.sort)
  end

  def test_count_tokens_error_is_raised_with_its_body
    message = "The provided model doesn't support counting tokens."
    stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 400, body: {message: message})

    err = assert_raises(Anthropic::Errors::BadRequestError) do
      make_client.messages.count_tokens(**COUNT_TOKENS_PARAMS)
    end

    assert_equal({message: message}, err.body)
    assert_equal(COUNT_TOKENS_URI, err.url.to_s)
  end

  def test_count_tokens_middleware_sees_canonical_request_and_response
    body = {inputTokens: 42, other: 1}.to_json
    stub_request(:post, COUNT_TOKENS_URI).to_return(
      status: 200,
      headers: {"content-type" => "application/json", "content-length" => body.bytesize.to_s},
      body: body
    )
    seen = []
    probe = lambda do |req, nxt|
      res = nxt.call(req)
      seen << req << res
      res
    end

    make_client(middleware: [probe]).beta.messages.count_tokens(
      **COUNT_TOKENS_PARAMS,
      betas: ["a-2025-01-01"]
    )

    seen => [req, res]
    assert_equal("/v1/messages/count_tokens", req.url.path)
    assert_equal({messages: [{role: :user, content: "hi"}], model: :m}, req.body)
    assert_equal("a-2025-01-01", req.headers["anthropic-beta"])
    assert_equal({"input_tokens" => 42, "other" => 1}, JSON.parse(res.body.join))
    assert_nil(res.headers["content-length"])
    assert_equal(42, res.parse.input_tokens)
  end

  def test_count_tokens_request_the_caller_wrapped_keeps_bedrock_response
    stub_request(:post, COUNT_TOKENS_URI).to_return_json(status: 200, body: {inputTokens: 42})
    body = {input: {invokeModel: {body: Base64.strict_encode64("{}")}}}

    counted = make_client.request(method: :post, path: "model/m/count-tokens", body: body)

    assert_equal({inputTokens: 42}, counted)
  end

  def test_count_tokens_leaves_a_bedrock_resource_request_alone
    uri = "https://bedrock.us-east-1.amazonaws.com/anthropic/v1/messages/count_tokens"
    [uri, COUNT_TOKENS_URI].each do
      stub_request(:post, _1).to_return_json(status: 200, body: {inputTokens: 42})
    end
    client = make_client

    as_built = client.request(
      method: :post,
      path: "v1/messages/count_tokens",
      body: COUNT_TOKENS_PARAMS,
      qualifiers: {bedrock: "true"}
    )
    count = client.beta.messages.count_tokens(**COUNT_TOKENS_PARAMS)

    assert_equal({inputTokens: 42}, as_built)
    assert_equal(42, count.input_tokens)
    assert_requested(:post, uri, times: 1) do |req|
      assert_equal(
        {"messages" => [{"role" => "user", "content" => "hi"}], "model" => "m"},
        JSON.parse(req.body)
      )
    end
    assert_requested(:post, COUNT_TOKENS_URI, times: 1) do |req|
      assert_equal([{"role" => "user", "content" => "hi"}], count_tokens_input(req.body)["messages"])
    end
  end

  # The redirected leg re-enters `adapt_request` with the prior leg's wrapped
  # body, which must go out unchanged and still have its response renamed.
  def test_count_tokens_redirect_resends_wrapped_body
    redirected = "https://bedrock-runtime.us-east-1.amazonaws.com/elsewhere"

    {
      make_client => ->(_req) { "Bearer test-api-key" },
      make_signing_client => method(:authorization_of)
    }.each do |client, expected_authorization|
      stub_request(:post, COUNT_TOKENS_URI).to_return(status: 307, headers: {"location" => "/elsewhere"})
      stub_request(:post, redirected).to_return_json(status: 200, body: {inputTokens: 42})

      count = client.messages.count_tokens(**COUNT_TOKENS_PARAMS)

      assert_equal(42, count.input_tokens)
      bodies = []
      assert_requested(:post, /./, times: 2) do |req|
        bodies << req.body
        assert_equal([{"role" => "user", "content" => "hi"}], count_tokens_input(req.body)["messages"])
        assert_equal(expected_authorization.call(req), req.headers.fetch("Authorization"))
      end
      assert_equal(1, bodies.uniq.length)
      WebMock.reset!
    end
  end

  # Per-request middleware reaches the Mantle beta surface and can
  # short-circuit before any HTTP.
  def test_mantle_request_options_middleware_applies_to_beta
    client = Anthropic::BedrockMantleClient.new(api_key: "k", aws_region: "us-east-1")
    hits = 0
    mock = lambda do |req, _nxt|
      hits += 1
      Anthropic::APIResponse.new(
        status: 200,
        headers: {"content-type" => "application/json"},
        body: "{}",
        request: req
      )
    end

    client.beta.messages.create(
      max_tokens: 1024,
      messages: [{content: "hi", role: :user}],
      model: :m,
      request_options: {middleware: [mock]}
    )

    assert_equal(1, hits)
    assert_not_requested(:any, /./)
  end

  # The provider middleware runs inside the chain, so the URL bound at the
  # top of `send_request` is the canonical `/v1/messages`. The terminal
  # captures the post-adapt provider URL so error reporting (and relative
  # redirects) reference what actually hit the wire.
  def test_status_error_url_is_provider_path
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke"
    stub_request(:post, uri).to_return_json(status: 400, body: {})

    err = assert_raises(Anthropic::Errors::BadRequestError) do
      make_client(max_retries: 0).messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-3-7-sonnet-latest"
      )
    end

    assert_equal(uri, err.url.to_s)
  end

  def test_stream_error_event_url_is_provider_path
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke-with-response-stream"
    stub_request(:post, uri).to_return(
      headers: {"content-type" => "text/event-stream"},
      body: "event: error\ndata: {}\n\n"
    )
    stream = make_client.messages.stream_raw(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: :"claude-3-7-sonnet-latest"
    )

    err = assert_raises(Anthropic::Errors::APIStatusError) { stream.to_a }

    assert_equal(uri, err.url.to_s)
  end

  def test_middleware_sees_canonical_request
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    seen = nil
    mw = lambda do |req, nxt|
      seen = req
      nxt.call(req)
    end

    make_client(middleware: [mw]).messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: :"claude-3-7-sonnet-latest"
    )

    assert_equal(:"claude-3-7-sonnet-latest", seen.body[:model])
    assert(seen.url.path.end_with?("/v1/messages"))
    assert_requested(:post, uri, times: 1) do |req|
      refute(JSON.parse(req.body).key?("model"))
    end
  end

  def test_retry_re_adapts_canonical_request
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke"
    stub_request(:post, uri).to_return_json({status: 500, body: {}}, {status: 200, body: {}})

    make_client(max_retries: 1).messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: :"claude-3-7-sonnet-latest"
    )

    # both attempts hit the provider URL with an intact, model-less body —
    # i.e. `:model` was still present in the canonical body on the retry
    assert_requested(:post, uri, times: 2) do |req|
      parsed = JSON.parse(req.body)
      refute(parsed.key?("model"))
      assert_equal(1024, parsed["max_tokens"])
      refute_empty(parsed["messages"])
    end
  end

  def test_retry_adapt_tolerates_frozen_req_members
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json(
      {status: 500, body: {}},
      {status: 500, body: {}},
      {status: 200, body: {}}
    )

    snapshot = nil
    probe = lambda do |req, nxt|
      # the SDK already freezes these; assert no FrozenError downstream and
      # that attempt 2's body is deep-byte-identical to attempt 0's.
      assert(req.headers.frozen? && req.url.frozen?)
      snapshot ||= Marshal.dump(req.body)
      assert_equal(snapshot, Marshal.dump(req.body))
      nxt.call(req)
    end

    client = make_client(max_retries: 2, middleware: [probe])
    client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

    assert_requested(:post, uri, times: 3)
  end

  # End-to-end: 5xx surfaces as a Response inside the chain (not a raise), the
  # SDK's outer retry loop fires, and the next attempt is re-adapted from the
  # same canonical request with `retry_count` incremented.
  def test_5xx_response_then_retry_then_readapt
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json({status: 503, body: {}}, {status: 200, body: {}})

    attempts = []
    probe = lambda do |req, nxt|
      res = nxt.call(req)
      attempts << {retry_count: req.retry_count, status: res.status, retryable: res.retryable?}
      res
    end

    make_client(max_retries: 1, middleware: [probe])
      .messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

    assert_equal(
      [{retry_count: 0, status: 503, retryable: true}, {retry_count: 1, status: 200, retryable: false}],
      attempts
    )
    assert_requested(:post, uri, times: 2)
  end

  # Locks the no-middleware Bedrock SigV4 path to pre-middleware wire
  # behaviour: with an empty chain, URL/body/stable-header-set must be exactly
  # what the SDK produced before adapt_request was introduced. SigV4
  # timestamp-dependent headers are checked for shape only.
  def test_empty_chain_wire_bytes_regression
    uri = "http://localhost/model/claude-3-5-haiku-20241022-v1:0/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    Anthropic::BedrockClient.new(
      base_url: "http://localhost",
      aws_region: "ca-west-1",
      aws_access_key: "ak",
      aws_secret_key: "sk",
      middleware: nil
    ).messages.create(
      max_tokens: 1024,
      messages: [{content: "Hello, world", role: :user}],
      model: "claude-3-5-haiku-20241022-v1:0"
    )

    fixture_body = {
      "max_tokens" => 1024,
      "messages" => [{"content" => "Hello, world", "role" => "user"}]
    }
    volatile = %w[
      Authorization
      X-Amz-Date
      X-Amz-Content-Sha256
      User-Agent
      X-Stainless-Arch
      X-Stainless-Os
      X-Stainless-Runtime
      X-Stainless-Runtime-Version
      X-Stainless-Package-Version
      X-Stainless-Timeout
      Accept-Encoding
      Content-Length
    ]

    assert_requested(:post, uri, times: 1) do |req|
      body = JSON.parse(req.body)
      assert_match(/\A\d{4}-\d{2}-\d{2}\z/, body.delete("anthropic_version"))
      assert_equal(fixture_body, body)
      assert_equal(
        {
          "Accept" => "application/json",
          "Content-Type" => "application/json",
          "Host" => "localhost",
          "X-Stainless-Lang" => "ruby",
          "X-Stainless-Retry-Count" => "0"
        },
        req.headers.except(*volatile)
      )
      assert_match(/^AWS4-HMAC-SHA256 Credential=ak/, req.headers.fetch("Authorization"))
      assert_nil(req.headers["X-Api-Key"])
    end
  end

  def test_header_signing
    stub_request(:post, "http://localhost/model/claude-3-7-sonnet-latest/invoke").to_return_json(
      status: 500,
      body: {}
    )

    anthropic =
      Anthropic::BedrockClient.new(
        base_url: "http://localhost",
        aws_region: "ca-west-1",
        aws_access_key: "my-aws-access",
        aws_secret_key: "my-aws-secret"
      )

    assert_raises(Anthropic::Errors::InternalServerError) do
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-3-7-sonnet-latest"
      )
    end

    acc = []
    assert_requested(:any, /./, times: 3) do |req|
      acc << (auth = req.headers.fetch("Authorization"))
      assert_match(/^AWS4-HMAC-SHA256 Credential=my-aws-access/, auth)
    end

    assert_equal(3, acc.uniq.length)
  end

  def test_each_request_is_signed_with_the_current_credentials
    original = Aws.config
    sent = []
    stub_request(:post, "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke")
      .with { sent << _1.headers }
      .to_return_json(status: 200, body: {})
    params = {max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m}
    provider = Struct.new(:credentials).new(Aws::Credentials.new("first-key", "first-secret", "first-token"))
    Aws.config = original.merge(credentials: provider)

    client = Anthropic::BedrockClient.new(aws_region: "us-east-1")
    client.messages.create(**params)
    provider.credentials = Aws::Credentials.new("second-key", "second-secret", "second-token")
    client.messages.create(**params)

    assert_equal(%w[first-key second-key], sent.map { _1.fetch("Authorization")[%r{Credential=([^/]+)}, 1] })
    assert_equal(%w[first-token second-token], sent.map { _1.fetch("X-Amz-Security-Token") })
    assert_equal("second-key", client.aws_credentials.access_key_id)
  ensure
    Aws.config = original
  end

  def test_api_key_auth
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke"
    stub_request(:post, uri).to_return_json(
      status: 200,
      body: {}
    )

    anthropic =
      Anthropic::BedrockClient.new(
        aws_region: "us-east-1",
        api_key: "test-api-key"
      )

    message =
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-3-7-sonnet-latest"
      )

    assert_pattern do
      message => Anthropic::Models::Message
    end

    assert_requested(:post, uri, times: 1) do |req|
      assert_equal("Bearer test-api-key", req.headers.fetch("Authorization"))
      assert_nil(req.headers["X-Api-Key"])
    end
    assert_nil(anthropic.aws_credentials)
  end

  def test_api_key_from_env
    original = ENV["AWS_BEARER_TOKEN_BEDROCK"]
    begin
      ENV["AWS_BEARER_TOKEN_BEDROCK"] = "env-api-key"
      client = Anthropic::BedrockClient.new(aws_region: "us-east-1")
      assert_equal("env-api-key", client.api_key)
    ensure
      if original.nil?
        ENV.delete("AWS_BEARER_TOKEN_BEDROCK")
      else
        ENV["AWS_BEARER_TOKEN_BEDROCK"] = original
      end
    end
  end

  def test_api_key_region_from_env
    names = %w[AWS_REGION AWS_DEFAULT_REGION ANTHROPIC_BEDROCK_BASE_URL]
    original = names.to_h { [_1, ENV.fetch(_1, nil)] }

    [
      [{"AWS_REGION" => "eu-west-1", "AWS_DEFAULT_REGION" => "ap-south-1"}, {}, "eu-west-1"],
      [{"AWS_DEFAULT_REGION" => "ap-south-1"}, {}, "ap-south-1"],
      [{"AWS_REGION" => "", "AWS_DEFAULT_REGION" => "ap-south-1"}, {}, "ap-south-1"],
      [{"AWS_REGION" => "eu-west-1"}, {aws_region: "ca-west-1"}, "ca-west-1"]
    ].each do |env, options, region|
      names.each { ENV.delete(_1) }
      ENV.update(env)
      uri = "https://bedrock-runtime.#{region}.amazonaws.com/model/m/invoke"
      stub_request(:post, uri).to_return_json(status: 200, body: {})

      client = Anthropic::BedrockClient.new(api_key: "test-api-key", **options)
      client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

      assert_equal(region, client.aws_region)
      assert_requested(:post, uri, times: 1)
      WebMock.reset!
    end
  ensure
    original.each { |name, value| value.nil? ? ENV.delete(name) : ENV[name] = value }
  end

  def test_api_key_mutual_exclusion
    assert_raises(ArgumentError) do
      Anthropic::BedrockClient.new(
        aws_region: "us-east-1",
        api_key: "test-api-key",
        aws_access_key: "example-access-key"
      )
    end
  end

  def test_api_key_env_mutual_exclusion
    original = ENV["AWS_BEARER_TOKEN_BEDROCK"]
    begin
      ENV["AWS_BEARER_TOKEN_BEDROCK"] = "env-api-key"
      assert_raises(ArgumentError) do
        Anthropic::BedrockClient.new(
          aws_region: "us-east-1",
          aws_access_key: "example-access-key"
        )
      end
    ensure
      if original.nil?
        ENV.delete("AWS_BEARER_TOKEN_BEDROCK")
      else
        ENV["AWS_BEARER_TOKEN_BEDROCK"] = original
      end
    end
  end

  def test_request_base_url
    uri = "https://bedrock-runtime.ca-west-1.amazonaws.com/model/claude-3-7-sonnet-latest/invoke"
    stub_request(:post, uri).to_return_json(
      status: 200,
      body: {}
    )

    anthropic =
      Anthropic::BedrockClient.new(
        aws_region: "ca-west-1",
        aws_access_key: "my-aws-access",
        aws_secret_key: "my-aws-secret"
      )

    message =
      anthropic.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: :"claude-3-7-sonnet-latest"
      )

    assert_pattern do
      message => Anthropic::Models::Message
    end
  end

  def test_empty_base_url_derives_from_region
    original = ENV.fetch("ANTHROPIC_BEDROCK_BASE_URL", nil)
    ENV["ANTHROPIC_BEDROCK_BASE_URL"] = ""

    assert_equal("https://bedrock-runtime.us-east-1.amazonaws.com", make_client.base_url.to_s)
    assert_equal("https://bedrock-runtime.us-east-1.amazonaws.com", make_client(base_url: "").base_url.to_s)
  ensure
    original.nil? ? ENV.delete("ANTHROPIC_BEDROCK_BASE_URL") : ENV["ANTHROPIC_BEDROCK_BASE_URL"] = original
  end

  # Fails when the generator adds a resource that `Anthropic::Helpers::Bedrock::Client::Beta` does not mount.
  def test_beta_mounts_every_generated_bedrock_resource
    client = make_client
    generated = Anthropic::Resources::Beta::Bedrock.new(client: client)
    names = Anthropic::Resources::Beta::Bedrock.public_instance_methods(false)

    assert_equal(
      names.to_h { [_1, generated.public_send(_1).class] },
      names.to_h { [_1, client.beta.public_send(_1).class] }
    )
  end

  {
    sig_v4: [
      {aws_access_key: "ak", aws_secret_key: "sk"},
      %r{\AAWS4-HMAC-SHA256 Credential=ak/\d{8}/us-east-1/bedrock/aws4_request}
    ],
    api_key: [{api_key: "test-api-key"}, /\ABearer test-api-key\z/]
  }.each do |auth, (credentials, authorization)|
    define_method(:"test_bedrock_resource_request_goes_to_the_bedrock_host_as_built_with_#{auth}") do
      uri = "https://bedrock.us-east-1.amazonaws.com/anthropic/v1/agents"
      stub_request(:post, uri).to_return_json(status: 200, body: {})
      client = Anthropic::BedrockClient.new(aws_region: "us-east-1", **credentials)

      client.beta.agents.create(model: "example-model", name: "example-agent")

      assert_requested(:post, uri, times: 1) do |req|
        assert_equal({"model" => "example-model", "name" => "example-agent"}, JSON.parse(req.body))
        assert_match(/\A\d{4}-\d{2}-\d{2}\z/, req.headers.fetch("Anthropic-Version"))
        assert_match(authorization, req.headers.fetch("Authorization"))
      end
    end
  end

  def test_bedrock_resource_request_is_signed_over_the_path_it_is_sent_to
    uri = "https://bedrock.us-east-1.amazonaws.com/anthropic/v1/agents"
    stub_request(:post, uri).to_return_json(status: 200, body: {})
    client = Anthropic::BedrockClient.new(aws_region: "us-east-1", aws_access_key: "ak", aws_secret_key: "sk")
    signed = []
    client.instance_variable_get(:@signer).define_singleton_method(:sign_request) do |**request|
      signed << request.fetch(:url).to_s
      super(**request)
    end

    client.beta.agents.create(model: "example-model", name: "example-agent")

    assert_equal([uri], signed)
    assert_requested(:post, uri, times: 1)
  end

  def test_bedrock_resource_request_adds_nothing_to_a_supplied_base_url_path
    uri = "https://bedrock.us-east-1.amazonaws.com/anthropic/v1/agents/agent_1"
    stub_request(:get, uri).to_return_json(status: 200, body: {id: "agent_1"})

    agent =
      make_client(base_url: "https://bedrock.us-east-1.amazonaws.com/anthropic").beta.agents.retrieve("agent_1")

    assert_equal("agent_1", agent.id)
    assert_requested(:get, uri, times: 1)
  end

  def test_bedrock_resource_request_goes_to_a_supplied_base_url
    original = ENV.fetch("ANTHROPIC_BEDROCK_BASE_URL", nil)
    ENV["ANTHROPIC_BEDROCK_BASE_URL"] = "https://env.example.com"
    uris = %w[
      https://env.example.com/v1/agents/agent_1
      https://bedrock-runtime.us-east-1.amazonaws.com/v1/agents/agent_1
    ]
    uris.each { stub_request(:get, _1).to_return_json(status: 200, body: {id: "agent_1"}) }

    agents = [
      make_client.beta.agents.retrieve("agent_1"),
      make_client(base_url: "https://bedrock-runtime.us-east-1.amazonaws.com").beta.agents.retrieve("agent_1")
    ]

    assert_equal(%w[agent_1 agent_1], agents.map(&:id))
    uris.each { assert_requested(:get, _1, times: 1) }
  ensure
    original.nil? ? ENV.delete("ANTHROPIC_BEDROCK_BASE_URL") : ENV["ANTHROPIC_BEDROCK_BASE_URL"] = original
  end

  def test_bedrock_resource_stream_is_read_as_server_sent_events
    uri = "https://bedrock.us-east-1.amazonaws.com/anthropic/v1/sessions/sesn_1/events/stream"
    stub_request(:get, uri).to_return(
      headers: {"content-type" => "text/event-stream"},
      body: %(event: session.status_idle\ndata: {"type":"session.status_idle","id":"sevt_1"}\n\n)
    )

    events = make_client.beta.sessions.events.stream_events("sesn_1").to_a

    assert_equal(["sevt_1"], events.map(&:id))
  end

  def test_beta_messages_request_still_goes_to_the_runtime_host
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/example-model/invoke"
    stub_request(:post, uri).to_return_json(status: 200, body: {})

    make_client.beta.messages.create(
      max_tokens: 16,
      messages: [{content: "Hello", role: :user}],
      model: "example-model"
    )

    assert_requested(:post, uri, times: 1) do |req|
      assert_includes(JSON.parse(req.body), "anthropic_version")
    end
  end

  # ANTHROPIC_CUSTOM_HEADERS applies to Bedrock clients like any other client.
  def test_custom_headers_env_applies
    original = ENV.fetch("ANTHROPIC_CUSTOM_HEADERS", nil)
    ENV["ANTHROPIC_CUSTOM_HEADERS"] = "x-custom-test: from-env"

    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    stub_request(:post, uri).to_return_json({status: 200, body: {}})

    make_client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

    assert_requested(:post, uri, times: 1) do |req|
      assert_equal("from-env", req.headers.transform_keys(&:downcase)["x-custom-test"])
      true
    end
  ensure
    original.nil? ? ENV.delete("ANTHROPIC_CUSTOM_HEADERS") : ENV["ANTHROPIC_CUSTOM_HEADERS"] = original
  end

  # The webhook signing key defaults from the env like the first-party client.
  # It is used only to verify inbound webhook payloads; nothing goes on the wire.
  def test_webhook_key_env_default
    original = ENV.fetch("ANTHROPIC_WEBHOOK_SIGNING_KEY", nil)
    ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"] = "whsec_fake_env_value"
    assert_equal("whsec_fake_env_value", make_client.webhook_key)
  ensure
    if original.nil?
      ENV.delete("ANTHROPIC_WEBHOOK_SIGNING_KEY")
    else
      ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"] =
        original
    end
  end

  def test_long_request_check_applies_unless_timeout_is_passed
    uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
    assert_long_request_check_unless_timeout_passed(uri) { make_client(**_1) }
  end

  # The Models API is not available on Bedrock — the resource must stay
  # unavailable rather than silently targeting routes the host does not serve.
  def test_models_not_available
    err = assert_raises(NotImplementedError) { make_client.models }
    assert_match(/list-available-models/, err.message)
  end

  def test_beta_models_list_raises_before_sending
    err = assert_raises(NotImplementedError) { make_client.beta.models.list }
    assert_match(/list-available-models/, err.message)
    assert_not_requested(:any, /./)
  end

  # A request that names no SDK method goes out, also to an endpoint that the platform lacks.
  def test_raw_requests_are_always_sent
    stub_request(:any, /./).to_return_json(status: 200, body: {})
    client = make_client
    %w[
      v1/messages/batches
      v1/models?beta=true
      v1/organizations/me
      v1/user_profiles
      v1/widgets
    ].each do |path|
      [path, "/#{path}"].each { assert_empty(client.request(method: :get, path: _1)) }
      assert_requested(:get, "https://bedrock-runtime.us-east-1.amazonaws.com/#{path}", times: 2)
    end
  end

  def test_files_raises_not_implemented
    assert_raises(NotImplementedError) { make_client.files }
  end

  def test_skills_raises_not_implemented
    assert_raises(NotImplementedError) { make_client.skills }
  end

  def test_user_profiles_raises_not_implemented
    err = assert_raises(NotImplementedError) { make_client.user_profiles }
    assert_equal("User profiles are not supported on Bedrock.", err.message)
  end

  def test_beta_user_profiles_raise_before_sending
    profiles = make_client.beta.user_profiles
    [
      -> { profiles.create },
      -> { profiles.retrieve("uprof_test") },
      -> { profiles.list },
      -> { profiles.create_enrollment_url("uprof_test") },
      -> { profiles.action_urls.create("uprof_test", action: {type: :enroll_end_user}) }
    ].each do |call|
      err = assert_raises(NotImplementedError, &call)
      assert_equal("User profiles are not supported on Bedrock.", err.message)
    end
  end

  def test_organization_routes_raise_before_sending
    client = make_client
    [
      -> { client.organization.users.list },
      -> { client.beta.organization.providers.google.projects.data_controls.retrieve("123") }
    ].each do |call|
      err = assert_raises(NotImplementedError, &call)
      assert_equal("Managing an organization is not supported on Bedrock.", err.message)
    end
    assert_not_requested(:any, /./)
  end

  # First-party static env keys must never fold into a Bedrock client.
  def test_does_not_fold_env_static_keys
    original = %w[ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN].to_h { [_1, ENV.fetch(_1, nil)] }
    begin
      ENV["ANTHROPIC_API_KEY"] = "env-api-key"
      ENV["ANTHROPIC_AUTH_TOKEN"] = "env-auth-token"

      uri = "https://bedrock-runtime.us-east-1.amazonaws.com/model/m/invoke"
      stub_request(:post, uri).to_return_json({status: 200, body: {}})

      client = Anthropic::BedrockClient.new(
        aws_region: "us-east-1",
        aws_access_key: "ak",
        aws_secret_key: "sk"
      )
      assert_nil(client.credentials)
      assert_nil(client.token_cache)
      client.messages.create(max_tokens: 1024, messages: [{content: "hi", role: :user}], model: :m)

      assert_requested(:post, uri, times: 1) do |req|
        headers = req.headers.transform_keys(&:downcase)
        refute(headers.key?("x-api-key"))
        refute_equal("Bearer env-api-key", headers["authorization"])
        refute_equal("Bearer env-auth-token", headers["authorization"])
        true
      end
    ensure
      original.each { |key, value| value.nil? ? ENV.delete(key) : ENV[key] = value }
    end
  end
end
