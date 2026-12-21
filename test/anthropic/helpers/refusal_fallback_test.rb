# frozen_string_literal: true

require_relative "../test_helper"

class AnthropicBetaRefusalFallbackMiddlewareTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  PARAMS = {
    model: "primary-model",
    max_tokens: 1024,
    messages: [{role: :user, content: "hi"}]
  }.freeze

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

  def make_client(fallbacks, **opts)
    @bodies = []
    @beta_headers = []
    @helper_headers = []
    Anthropic::Client.new(
      base_url: "http://localhost",
      api_key: "my-anthropic-api-key",
      middleware: [Anthropic::BetaRefusalFallbackMiddleware.new(fallbacks, **opts)]
    )
  end

  def message_body(model, **overrides)
    {
      id: "msg_1",
      type: "message",
      role: "assistant",
      model: model,
      content: [],
      stop_reason: "end_turn",
      stop_sequence: nil,
      usage: {input_tokens: 1, output_tokens: 1}
    }.merge(overrides)
  end

  def refusal_body(model, fallback_credit_token: nil)
    message_body(
      model,
      stop_reason: "refusal",
      stop_details: {
        type: "refusal",
        category: nil,
        explanation: nil,
        fallback_credit_token: fallback_credit_token,
        fallback_has_prefill_claim: nil,
        recommended_model: nil
      }
    )
  end

  def stub_responses(*bodies)
    responses = bodies.map { {status: 200, body: _1} }
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      @beta_headers << req.headers["Anthropic-Beta"]
      @helper_headers << req.headers["X-Stainless-Helper"]
      true
    end
      .to_return_json(*responses)
  end

  # — non-streaming —

  def test_retries_a_refusal_with_the_fallback_params_and_credit_token
    stub_responses(
      refusal_body("primary-model", fallback_credit_token: "credit-token"),
      message_body("fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    result = client.beta.messages.create(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal("fallback-model", result.model)
    assert_equal(:end_turn, result.stop_reason)
    assert_equal(%w[primary-model fallback-model], @bodies.map { _1["model"] })
    assert_equal({"token" => "credit-token", "mode" => "best_effort"}, @bodies[1]["fallback_credit_token"])
  end

  def test_pins_the_conversation_to_the_accepted_fallback_via_fallback_state
    stub_responses(
      refusal_body("primary-model"),
      message_body("fallback-model"),
      message_body("fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    state = Anthropic::BetaFallbackState.new
    client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})
    assert_equal(0, state.index)

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})
    assert_equal(%w[primary-model fallback-model fallback-model], @bodies.map { _1["model"] })
  end

  def test_throws_if_fallback_state_index_is_out_of_bounds
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new
    state.index = 1

    err = assert_raises(Anthropic::Errors::Error) do
      client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})
    end
    assert_match(/out of bounds for a chain of 1 fallback/, err.message)
  end

  def test_warns_once_when_falling_back_without_a_fallback_state
    stub_responses(
      refusal_body("primary-model"),
      message_body("fallback-model"),
      refusal_body("primary-model"),
      message_body("fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    _out, err = capture_io do
      client.beta.messages.create(**PARAMS)
      client.beta.messages.create(**PARAMS)
    end
    assert_equal(1, err.scan("fell back without").length)
    assert_match(/fallback_state/, err)
  end

  def test_a_separate_conversation_is_unaffected_by_another_state
    stub_responses(
      refusal_body("primary-model"),
      message_body("fallback-model"),
      message_body("primary-model")
    )
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})
    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})
    assert_equal(%w[primary-model fallback-model primary-model], @bodies.map { _1["model"] })
  end

  def test_leaves_accepted_requests_and_the_response_untouched
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    state = Anthropic::BetaFallbackState.new
    result = client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_equal("primary-model", result.model)
    assert_equal(1, @bodies.length)
    refute(@bodies[0].key?("fallback_credit_token"))
    assert_nil(state.index)
  end

  def test_throws_when_the_request_carries_a_server_side_fallbacks_param
    client = make_client([{model: "fallback-model"}])

    err = assert_raises(Anthropic::Errors::Error) do
      client.beta.messages.create(**PARAMS, fallbacks: [{model: "server-fallback-model"}])
    end
    assert_match(/`fallbacks:` request param is not supported/, err.message)
  end

  def test_throws_when_the_request_enables_resumption
    client = make_client([{model: "fallback-model"}])

    err = assert_raises(Anthropic::Errors::Error) do
      client.beta.messages.create(**PARAMS, resumption: {type: :enabled})
    end
    assert_match(/does not support `resumption:`/, err.message)
    assert_not_requested(:post, "http://localhost/v1/messages")
  end

  def test_ignores_the_non_beta_messages_endpoint
    stub_request(:post, "http://localhost/v1/messages")
      .to_return_json(status: 200, body: refusal_body("primary-model", fallback_credit_token: "tok"))
    client = make_client([{model: "fallback-model"}])

    result = client.messages.create(**PARAMS)
    assert_equal(:refusal, result.stop_reason)
  end

  def test_ignores_a_request_with_the_beta_query_and_no_qualifier
    url = "http://localhost/v1/messages?beta=true"
    stub_request(:post, url)
      .to_return_json(status: 200, body: refusal_body("primary-model", fallback_credit_token: "tok"))
    client = make_client([{model: "fallback-model"}])

    client.request(method: :post, path: "v1/messages?beta=true", body: PARAMS)

    assert_requested(:post, url, times: 1) { assert_nil(_1.headers["Anthropic-Beta"]) }
  end

  def test_handles_a_request_with_the_beta_qualifier
    stub_request(:post, "http://localhost/v1/messages").to_return_json(
      {status: 200, body: refusal_body("primary-model")},
      {status: 200, body: message_body("fallback-model")}
    )
    client = make_client([{model: "fallback-model"}])

    result = client.request(
      method: :post,
      path: "v1/messages",
      qualifiers: {beta: "true"},
      body: PARAMS,
      model: Anthropic::Beta::BetaMessage,
      options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal("fallback-model", result.model)
  end

  def test_walks_each_hop_through_the_chain_until_a_model_accepts
    stub_responses(
      refusal_body("primary-model"),
      refusal_body("mid-model"),
      message_body("last-model", content: [{type: "text", text: "ok"}])
    )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    result = client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_equal("last-model", result.model)
    assert_equal(1, state.index)
    assert_equal(%w[primary-model mid-model last-model], @bodies.map { _1["model"] })
    assert_equal([:fallback, :fallback, :text], result.content.map(&:type))
    assert_equal("primary-model", result.content[0].from.model)
    assert_equal("mid-model", result.content[0].to.model)
    assert_equal("mid-model", result.content[1].from.model)
    assert_equal("last-model", result.content[1].to.model)
    assert_equal("ok", result.content[2].text)
  end

  def test_a_pinned_start_seams_from_the_pinned_entry
    stub_responses(
      refusal_body("mid-model"),
      message_body("last-model", content: [{type: "text", text: "ok"}])
    )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    state.index = 0
    result = client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_equal(%w[mid-model last-model], @bodies.map { _1["model"] })
    assert_equal(:fallback, result.content[0].type)
    assert_equal("mid-model", result.content[0].from.model)
    assert_equal("last-model", result.content[0].to.model)
  end

  def test_returns_the_final_refusal_once_the_chain_is_exhausted
    stub_responses(refusal_body("primary-model"), refusal_body("fallback-model"))
    client = make_client([{model: "fallback-model"}])

    result = client.beta.messages.create(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal("fallback-model", result.model)
    assert_equal(:refusal, result.stop_reason)
    assert_equal(2, @bodies.length)
  end

  def test_strips_replayed_fallback_blocks_from_history
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(
      **PARAMS,
      messages: [
        {role: :user, content: "hi"},
        {
          role: :assistant,
          content: [
            {type: :fallback, from: {model: "a"}, to: {model: "b"}},
            {"type" => "fallback", "from" => {"model" => "a"}, "to" => {"model" => "b"}},
            {type: :text, text: "prev"}
          ]
        },
        {role: :assistant, content: [{type: "fallback", from: {model: "a"}, to: {model: "b"}}]},
        {role: :user, content: "again"}
      ]
    )

    sent = @bodies[0]["messages"]
    assert_equal(3, sent.length)
    assert_equal([{"type" => "text", "text" => "prev"}], sent[1]["content"])
    assert_equal("again", sent[2]["content"])
  end

  def test_stripping_keeps_messages_that_were_already_empty
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(
      **PARAMS,
      messages: [
        {role: :system, content: [], output_config: {effort: :high}},
        {role: :user, content: "hi"},
        {role: :assistant, content: [{type: :fallback, from: {model: "a"}, to: {model: "b"}}]},
        Anthropic::Beta::BetaMessageParam.new(role: :system, content: [], output_config: {effort: :low}),
        {role: :user, content: "again"}
      ]
    )

    sent = @bodies[0]["messages"]
    assert_equal(4, sent.length)
    assert_equal({"role" => "system", "content" => [], "output_config" => {"effort" => "high"}}, sent[0])
    assert_equal("hi", sent[1]["content"])
    assert_equal({"role" => "system", "content" => [], "output_config" => {"effort" => "low"}}, sent[2])
    assert_equal("again", sent[3]["content"])
  end

  def test_skips_a_failed_hop_and_continues
    json = {"content-type" => "application/json"}
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(
        {
          status: 200,
          headers: json,
          body: JSON.generate(refusal_body("primary-model", fallback_credit_token: "tok"))
        },
        {status: 503, headers: json, body: '{"error":"overloaded"}'},
        {
          status: 200,
          headers: json,
          body: JSON.generate(message_body("last-model", content: [{type: "text", text: "ok"}]))
        }
      )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    result = client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_equal(%w[primary-model mid-model last-model], @bodies.map { _1["model"] })
    assert_equal({"token" => "tok", "mode" => "best_effort"}, @bodies[2]["fallback_credit_token"])
    assert_equal("last-model", result.model)
    assert_equal(1, state.index)
    # Exactly one seam, primary -> last (the failed mid hop is skipped entirely).
    seams = result.content.select { _1.type == :fallback }
    assert_equal(1, seams.length)
    assert_equal("primary-model", seams[0].from.model)
    assert_equal("last-model", seams[0].to.model)
  end

  def test_surfaces_the_prior_refusal_when_the_terminal_hop_fails
    json = {"content-type" => "application/json"}
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(
        {
          status: 200,
          headers: json,
          body: JSON.generate(refusal_body("primary-model", fallback_credit_token: "tok"))
        },
        {status: 503, headers: json, body: '{"error":"overloaded"}'}
      )
    client = make_client([{model: "fallback-model"}])

    state = Anthropic::BetaFallbackState.new
    result = client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_equal(2, @bodies.length)
    assert_equal("primary-model", result.model)
    assert_equal(:refusal, result.stop_reason)
    assert_nil(state.index)
  end

  def test_does_not_pin_when_the_chain_is_exhausted
    stub_responses(refusal_body("primary-model"), refusal_body("fallback-model"))
    client = make_client([{model: "fallback-model"}])

    state = Anthropic::BetaFallbackState.new
    client.beta.messages.create(**PARAMS, request_options: {fallback_state: state})

    assert_nil(state.index)
  end

  def test_accepts_typed_fallback_param_entries
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([Anthropic::Beta::BetaFallbackParam.new(model: "fallback-model", max_tokens: 512)])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

    assert_equal("fallback-model", @bodies[1]["model"])
    assert_equal(512, @bodies[1]["max_tokens"])
  end

  def test_hop_entry_patches_the_original_params
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", max_tokens: 512, thinking: nil}])

    client.beta.messages.create(
      **PARAMS,
      inference_geo: "us",
      thinking: {type: :enabled, budget_tokens: 1024},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    retried = @bodies[1]
    # set → overrides
    assert_equal(512, retried["max_tokens"])
    # explicit nil → unsets (key absent, not sent as null)
    refute(retried.key?("thinking"))
    # absent → original value kept
    assert_equal("us", retried["inference_geo"])
  end

  def test_string_keyed_entry_patches_like_a_symbol_keyed_entry
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{"model" => "fallback-model", "max_tokens" => 512, "thinking" => nil}])

    client.beta.messages.create(
      **PARAMS,
      inference_geo: "us",
      thinking: {type: :enabled, budget_tokens: 1024},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    retried = @bodies[1]
    assert_equal("fallback-model", retried["model"])
    assert_equal(512, retried["max_tokens"])
    refute(retried.key?("thinking"))
    assert_equal("us", retried["inference_geo"])
  end

  def test_typed_entry_with_explicit_nil_unsets_the_param
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([Anthropic::Beta::BetaFallbackParam.new(model: "fallback-model", thinking: nil)])

    client.beta.messages.create(
      **PARAMS,
      thinking: {type: :enabled, budget_tokens: 1024},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    refute(@bodies[1].key?("thinking"))
  end

  def test_between_tools_thinking_degrades_to_disabled_on_the_hop
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(
      **PARAMS,
      thinking: {type: :between_tools},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal({"type" => "between_tools"}, @bodies[0]["thinking"])
    assert_equal({"type" => "disabled"}, @bodies[1]["thinking"])
  end

  def test_an_entry_that_sets_thinking_overrides_between_tools
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", thinking: {type: :between_tools}}])

    client.beta.messages.create(
      **PARAMS,
      thinking: {type: :between_tools},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal({"type" => "between_tools"}, @bodies[1]["thinking"])
  end

  def test_each_hop_patches_the_original_params_not_the_previous_hop
    stub_responses(
      refusal_body("primary-model"),
      refusal_body("mid-model"),
      message_body("last-model")
    )
    client = make_client(
      [{model: "mid-model", max_tokens: 512, thinking: nil}, {model: "last-model"}]
    )

    client.beta.messages.create(
      **PARAMS,
      thinking: {type: :enabled, budget_tokens: 1024},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    hop1 = @bodies[1]
    hop2 = @bodies[2]
    assert_equal(512, hop1["max_tokens"])
    refute(hop1.key?("thinking"))
    # Hop 2 patches the original request: hop 1's override and unset don't leak.
    assert_equal("last-model", hop2["model"])
    assert_equal(1024, hop2["max_tokens"])
    assert_equal({"type" => "enabled", "budget_tokens" => 1024}, hop2["thinking"])
  end

  # `output_config` patches one level deep: subfields override/unset/keep
  # individually against the original `output_config`.

  ORIGINAL_OUTPUT_CONFIG = {
    effort: :low,
    format: {type: :json_schema, schema: {type: "object"}}
  }.freeze

  def test_output_config_subfield_set_merges_with_existing_subfields
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", output_config: {effort: :high}}])

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    oc = @bodies[1]["output_config"]
    assert_equal("high", oc["effort"])
    assert_equal({"type" => "json_schema", "schema" => {"type" => "object"}}, oc["format"])
  end

  def test_output_config_subfield_nil_unsets_only_that_subfield
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", output_config: {effort: nil}}])

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    oc = @bodies[1]["output_config"]
    refute(oc.key?("effort"))
    assert_equal({"type" => "json_schema", "schema" => {"type" => "object"}}, oc["format"])
  end

  def test_output_config_explicit_nil_unsets_the_whole_config
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", output_config: nil}])

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    refute(@bodies[1].key?("output_config"))
  end

  def test_absent_output_config_leaves_the_original
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", max_tokens: 512}])

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal(
      {"effort" => "low", "format" => {"type" => "json_schema", "schema" => {"type" => "object"}}},
      @bodies[1]["output_config"]
    )
  end

  def test_output_config_subfields_are_created_when_the_original_has_none
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", output_config: {effort: :high, format: nil}}])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

    assert_equal({"effort" => "high"}, @bodies[1]["output_config"])
  end

  # An emptied `output_config` is dropped, never sent as `{}` — whether the
  # hop unset every existing subfield or only patched nils onto an absent
  # original. An `output_config` the hop doesn't touch stays as-is.

  def test_output_config_all_nil_subfields_add_no_key_when_the_original_has_none
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", output_config: {effort: nil, format: nil}}])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

    refute(@bodies[1].key?("output_config"))
  end

  def test_untouched_empty_output_config_is_left_untouched
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    client = make_client([{model: "fallback-model", max_tokens: 512}])

    client.beta.messages.create(
      **PARAMS,
      output_config: {},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    assert_equal({}, @bodies[1]["output_config"])
  end

  def test_typed_output_config_uses_api_field_names_and_patches_subfields
    stub_responses(refusal_body("primary-model"), message_body("fallback-model"))
    typed = Anthropic::Beta::BetaFallbackParam.new(
      model: "fallback-model",
      output_config: Anthropic::Beta::BetaOutputConfig.new(effort: nil)
    )
    client = make_client([typed])

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    oc = @bodies[1]["output_config"]
    refute(oc.key?("effort"))
    assert_equal({"type" => "json_schema", "schema" => {"type" => "object"}}, oc["format"])
  end

  def test_output_config_overrides_do_not_leak_across_hops
    stub_responses(
      refusal_body("primary-model"),
      refusal_body("mid-model"),
      message_body("last-model")
    )
    client = make_client(
      [{model: "mid-model", output_config: {effort: nil, format: nil}}, {model: "last-model"}]
    )

    client.beta.messages.create(
      **PARAMS,
      output_config: ORIGINAL_OUTPUT_CONFIG,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    )

    hop1 = @bodies[1]
    hop2 = @bodies[2]
    # Hop 1 unset every subfield, so the whole (now-empty) config is omitted.
    refute(hop1.key?("output_config"))
    # Hop 2 patches the ORIGINAL: the full original config is back intact.
    assert_equal(
      {"effort" => "low", "format" => {"type" => "json_schema", "schema" => {"type" => "object"}}},
      hop2["output_config"]
    )
  end

  # — beta header —

  def test_sends_the_fallback_credit_beta_on_original_and_fallback_requests
    stub_responses(
      refusal_body("primary-model", fallback_credit_token: "tok"),
      message_body("fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

    assert_equal(%w[fallback-credit-2026-07-01 fallback-credit-2026-07-01], @beta_headers)
  end

  def test_betas_option_replaces_the_default
    stub_responses(message_body("primary-model"))
    client = make_client(
      [{model: "fallback-model"}],
      betas: %w[fallback-credit-2027-01-01 interleaved-thinking-2025-05-14]
    )

    client.beta.messages.create(**PARAMS)
    assert_equal(["fallback-credit-2027-01-01,interleaved-thinking-2025-05-14"], @beta_headers)
  end

  def test_empty_betas_sends_no_beta_header
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}], betas: [])

    client.beta.messages.create(**PARAMS)
    assert_equal([nil], @beta_headers)
  end

  def test_does_not_duplicate_a_beta_already_on_the_request
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(**PARAMS, betas: ["fallback-credit-2026-07-01"])
    assert_equal(["fallback-credit-2026-07-01"], @beta_headers)
  end

  def test_appends_to_betas_already_on_the_request
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(**PARAMS, betas: ["interleaved-thinking-2025-05-14"])
    assert_equal(["interleaved-thinking-2025-05-14,fallback-credit-2026-07-01"], @beta_headers)
  end

  def test_tags_original_and_fallback_requests_with_the_helper_header
    stub_responses(
      refusal_body("primary-model", fallback_credit_token: "tok"),
      message_body("fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(**PARAMS, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

    assert_equal(%w[fallback-refusal-middleware fallback-refusal-middleware], @helper_headers)
  end

  def test_helper_tag_appends_to_a_helper_header_already_on_the_request
    stub_responses(message_body("primary-model"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.create(
      **PARAMS,
      request_options: {extra_headers: {"x-stainless-helper" => "BetaToolRunner"}}
    )
    assert_equal(["BetaToolRunner, fallback-refusal-middleware"], @helper_headers)
  end

  # — streaming —

  def sse_event(type, data)
    "event: #{type}\ndata: #{JSON.generate(data)}\n\n"
  end

  def refusal_stream(model, token:, partial_text: nil, has_prefill_claim: false, start_overrides: {})
    out = +""
    out << sse_event(
      "message_start",
      {
        type: "message_start",
        message: message_body(
          model,
          stop_reason: nil,
          usage: {input_tokens: 5, output_tokens: 0},
          **start_overrides
        )
      }
    )
    if partial_text
      out << sse_event(
        "content_block_start",
        {type: "content_block_start", index: 0, content_block: {type: "text", text: ""}}
      )
      out << sse_event(
        "content_block_delta",
        {
          type: "content_block_delta",
          index: 0,
          delta: {type: "text_delta", text: partial_text}
        }
      )
    end
    out << sse_event(
      "message_delta",
      {
        type: "message_delta",
        delta: {
          stop_reason: "refusal",
          stop_sequence: nil,
          container: nil,
          stop_details: {
            type: "refusal",
            category: nil,
            explanation: nil,
            fallback_credit_token: token,
            fallback_has_prefill_claim: has_prefill_claim,
            recommended_model: nil
          }
        },
        usage: {output_tokens: 3}
      }
    )
    out << sse_event("message_stop", {type: "message_stop"})
  end

  def accept_stream(model, text:, start_overrides: {}, delta_overrides: {})
    out = +""
    out << sse_event(
      "message_start",
      {type: "message_start", message: message_body(model, stop_reason: nil, **start_overrides)}
    )
    out << sse_event(
      "content_block_start",
      {type: "content_block_start", index: 0, content_block: {type: "text", text: ""}}
    )
    out << sse_event(
      "content_block_delta",
      {type: "content_block_delta", index: 0, delta: {type: "text_delta", text: text}}
    )
    out << sse_event("content_block_stop", {type: "content_block_stop", index: 0})
    out << sse_event(
      "message_delta",
      {
        type: "message_delta",
        delta: {
          stop_reason: "end_turn",
          stop_sequence: nil,
          container: nil,
          stop_details: nil
        },
        usage: {input_tokens: 7, output_tokens: 9},
        **delta_overrides
      }
    )
    out << sse_event("message_stop", {type: "message_stop"})
  end

  def stub_streams(*sse_bodies)
    responses = sse_bodies.map do |b|
      {status: 200, headers: {"content-type" => "text/event-stream"}, body: b}
    end
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(*responses)
  end

  def test_streaming_passes_through_a_non_refusal_unchanged
    stub_streams(accept_stream("primary-model", text: "hello"))
    client = make_client([{model: "fallback-model"}])

    events = client.beta.messages.stream_raw(**PARAMS).to_a

    assert_equal(1, @bodies.length)
    assert_equal(:end_turn, events.find { _1.type == :message_delta }.delta.stop_reason)
    refute(events.any? { _1.type == :content_block_start && _1.content_block.type == :fallback })
  end

  def test_streaming_splices_a_fallback_after_a_refusal
    stub_streams(
      refusal_stream("primary-model", token: "tok-1", partial_text: "partial ", has_prefill_claim: true),
      accept_stream("fallback-model", text: "rest")
    )
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new

    events = client.beta.messages.stream_raw(**PARAMS, request_options: {fallback_state: state}).to_a

    assert_equal(2, @bodies.length)
    assert_equal("fallback-model", @bodies[1]["model"])
    assert_equal({"token" => "tok-1", "mode" => "best_effort"}, @bodies[1]["fallback_credit_token"])
    assert_equal(
      [{"role" => "assistant", "content" => [{"type" => "text", "text" => "partial "}]}],
      @bodies[1]["messages"].select { _1["role"] == "assistant" }
    )
    assert_equal(0, state.index)

    # one message_start (the spliced hop's is suppressed)
    assert_equal(1, events.count { _1.type == :message_start })
    # block indices: 0 = partial text, 1 = fallback seam, 2 = spliced text
    indices = events.select { _1.type == :content_block_start }.map(&:index)
    assert_equal([0, 1, 2], indices)
    seam = events.find { _1.type == :content_block_start && _1.index == 1 }.content_block
    assert_equal(:fallback, seam.type)
    assert_equal("primary-model", seam.from.model)
    assert_equal("fallback-model", seam.to.model)

    delta = events.find { _1.type == :message_delta }
    assert_equal(:end_turn, delta.delta.stop_reason)
    iters = delta.usage.iterations
    assert_equal([:message, :fallback_message], iters.map(&:type))
    assert_equal(%w[primary-model fallback-model], iters.map(&:model))
    # the spliced fallback's message_start (not re-emitted) had no `input_transformations`, so the
    # emitted message_delta gains none
    refute(delta.to_h.key?(:input_transformations))
  end

  def with_iterations(stream, types)
    stream.sub(/^data: (\{"type":"message_delta".*)$/) do
      delta = JSON.parse(Regexp.last_match(1))
      counts = {input_tokens: 1, output_tokens: 1, cache_read_input_tokens: 0, cache_creation_input_tokens: 0}
      delta["usage"]["iterations"] = types.map { {type: _1, **counts} }
      "data: #{JSON.generate(delta)}"
    end
  end

  def test_streaming_keeps_the_iterations_that_each_hop_reports
    stub_streams(
      with_iterations(refusal_stream("primary-model", token: "tok-1"), [:compaction]),
      with_iterations(refusal_stream("second-model", token: "tok-2"), [:message, :advisor_message, :message]),
      with_iterations(accept_stream("third-model", text: "rest"), [:message, :message, :compaction])
    )
    client = make_client([{model: "second-model"}, {model: "third-model"}])
    state = Anthropic::BetaFallbackState.new

    events = client.beta.messages.stream_raw(**PARAMS, request_options: {fallback_state: state}).to_a

    iterations = events.find { _1.type == :message_delta }.usage.iterations
    assert_equal(
      [:compaction, :message, :message, :advisor_message, :message, :message, :fallback_message, :compaction],
      iterations.map(&:type)
    )
    assert_equal(%w[primary-model second-model third-model], iterations.filter_map { _1[:model] })
  end

  INPUT_TRANSFORMATIONS = [
    {type: "thinking_dropped", path: "messages.1.content.0", reason: "model_binding_mismatch"}
  ].freeze

  def test_streaming_forwards_the_spliced_hop_input_transformations_on_the_terminal_delta
    stub_streams(
      refusal_stream("primary-model", token: "tok-1"),
      accept_stream(
        "fallback-model",
        text: "rest",
        start_overrides: {input_transformations: INPUT_TRANSFORMATIONS}
      )
    )
    client = make_client([{model: "fallback-model"}])

    events = client.beta.messages.stream_raw(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    delta = events.find { _1.type == :message_delta }
    assert_equal(1, delta.input_transformations.length)
    dropped = delta.input_transformations.first
    assert_equal(:thinking_dropped, dropped.type)
    assert_equal("messages.1.content.0", dropped.path)
    assert_equal(:model_binding_mismatch, dropped.reason)
  end

  def test_streaming_keeps_input_transformations_already_on_the_spliced_terminal_delta
    stub_streams(
      refusal_stream("primary-model", token: "tok-1"),
      accept_stream(
        "fallback-model",
        text: "rest",
        start_overrides: {input_transformations: INPUT_TRANSFORMATIONS},
        delta_overrides: {input_transformations: []}
      )
    )
    client = make_client([{model: "fallback-model"}])

    events = client.beta.messages.stream_raw(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    delta = events.find { _1.type == :message_delta }
    assert_equal([], delta.input_transformations)
  end

  def test_streaming_forwards_a_refused_spliced_hop_input_transformations_when_the_chain_degrades
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          body: refusal_stream("primary-model", token: "tok-1")
        },
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          # Spliced (message_start not re-emitted): contributes a block, then refuses with a fresh token.
          body: refusal_stream(
            "mid-model",
            token: "tok-2",
            partial_text: "partial",
            start_overrides: {input_transformations: INPUT_TRANSFORMATIONS}
          )
        },
        {status: 503, headers: {"content-type" => "application/json"}, body: '{"error":"overloaded"}'}
      )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    events = client.beta.messages.stream_raw(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal(%w[primary-model mid-model last-model], @bodies.map { _1["model"] })
    delta = events.find { _1.type == :message_delta }
    assert_equal(:refusal, delta.delta.stop_reason)
    assert_equal("last-model", delta.delta.stop_details.recommended_model)
    # mid-model's message_start (not re-emitted) carried the list; it is copied onto the emitted
    # refusal message_delta.
    assert_equal(1, delta.input_transformations.length)
    assert_equal("messages.1.content.0", delta.input_transformations.first.path)
  end

  def test_streaming_omits_prefill_when_refusal_grants_no_claim
    stub_streams(
      refusal_stream("primary-model", token: "tok-1", partial_text: "partial", has_prefill_claim: false),
      accept_stream("fallback-model", text: "rest")
    )
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.stream_raw(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal(2, @bodies.length)
    refute(@bodies[1]["messages"].any? { _1["role"] == "assistant" })
  end

  {
    into_replayed_block: {"content" => "SUMMARY", "encrypted_content" => "ENC"},
    without_encrypted_content: {"content" => "SUMMARY"}
  }.each do |name, values|
    define_method(:"test_streaming_folds_compaction_delta_#{name}") do
      refusal = refusal_stream("primary-model", token: "tok-1", partial_text: "x", has_prefill_claim: true)
      refusal.sub!('{"type":"text","text":""}', '{"type":"compaction","content":null}')
      refusal.sub!('{"type":"text_delta","text":"x"}', JSON.generate({type: "compaction_delta", **values}))
      stub_streams(refusal, accept_stream("fallback-model", text: "rest"))
      client = make_client([{model: "fallback-model"}])

      client.beta.messages.stream_raw(
        **PARAMS,
        request_options: {fallback_state: Anthropic::BetaFallbackState.new}
      ).to_a

      assert_equal([{"type" => "compaction", **values}], @bodies[1]["messages"].last["content"])
    end
  end

  def test_streaming_chains_through_multiple_refusals
    stub_streams(
      refusal_stream("primary-model", token: "tok-1"),
      refusal_stream("mid-model", token: "tok-2"),
      accept_stream("last-model", text: "ok")
    )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    events = client.beta.messages.stream_raw(
      **PARAMS,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal(%w[primary-model mid-model last-model], @bodies.map { _1["model"] })
    assert_equal({"token" => "tok-2", "mode" => "best_effort"}, @bodies[2]["fallback_credit_token"])
    seams = events.select { _1.type == :content_block_start && _1.content_block.type == :fallback }
    assert_equal(2, seams.length)
    delta = events.find { _1.type == :message_delta }
    assert_equal([:message, :message, :fallback_message], delta.usage.iterations.map(&:type))
  end

  def test_streaming_surfaces_refusal_when_no_credit_token
    stub_streams(refusal_stream("primary-model", token: nil))
    client = make_client([{model: "fallback-model"}])

    events = client.beta.messages.stream_raw(**PARAMS).to_a

    assert_equal(1, @bodies.length)
    assert_equal(:refusal, events.find { _1.type == :message_delta }.delta.stop_reason)
  end

  def test_streaming_skips_a_failed_hop_and_continues
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          body: refusal_stream("primary-model", token: "tok")
        },
        {status: 503, headers: {"content-type" => "application/json"}, body: '{"error":"overloaded"}'},
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          body: accept_stream("last-model", text: "ok")
        }
      )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    events = client.beta.messages.stream_raw(**PARAMS, request_options: {fallback_state: state}).to_a

    assert_equal(%w[primary-model mid-model last-model], @bodies.map { _1["model"] })
    assert_equal({"token" => "tok", "mode" => "best_effort"}, @bodies[2]["fallback_credit_token"])
    assert_equal(:end_turn, events.find { _1.type == :message_delta }.delta.stop_reason)
    assert_equal(1, state.index)
    # Exactly one seam, primary -> last (no phantom seam for the failed mid hop).
    seams = events.select { _1.type == :content_block_start && _1.content_block.type == :fallback }
    assert_equal(1, seams.length)
    assert_equal("primary-model", seams[0].content_block.from.model)
    assert_equal("last-model", seams[0].content_block.to.model)
  end

  def test_streaming_does_not_pin_when_the_chain_is_exhausted
    stub_streams(
      refusal_stream("primary-model", token: "tok"),
      refusal_stream("fallback-model", token: "tok2")
    )
    client = make_client([{model: "fallback-model"}])

    state = Anthropic::BetaFallbackState.new
    events = client.beta.messages.stream_raw(**PARAMS, request_options: {fallback_state: state}).to_a

    delta = events.find { _1.type == :message_delta }
    assert_equal(:refusal, delta.delta.stop_reason)
    # The declined final hop is recorded as a `message` iteration, not `fallback_message`.
    assert_equal([:message, :message], delta.usage.iterations.map(&:type))
    assert_nil(state.index)
  end

  def test_streaming_between_tools_thinking_degrades_to_disabled_on_the_hop
    stub_streams(refusal_stream("primary-model", token: "tok-1"), accept_stream("fallback-model", text: "ok"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.stream_raw(
      **PARAMS,
      thinking: {type: :between_tools},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal({"type" => "between_tools"}, @bodies[0]["thinking"])
    assert_equal({"type" => "disabled"}, @bodies[1]["thinking"])
  end

  def test_streaming_degrades_between_tools_even_when_the_entry_sets_thinking
    stub_streams(refusal_stream("primary-model", token: "tok-1"), accept_stream("fallback-model", text: "ok"))
    client = make_client([{model: "fallback-model", thinking: {type: :between_tools}}])

    client.beta.messages.stream_raw(
      **PARAMS,
      thinking: {type: :between_tools},
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal({"type" => "disabled"}, @bodies[1]["thinking"])
  end

  def test_streaming_entry_with_nil_speed_removes_speed_from_the_hop
    stub_streams(refusal_stream("primary-model", token: "tok-1"), accept_stream("fallback-model", text: "ok"))
    client = make_client([{model: "fallback-model", speed: nil}])

    client.beta.messages.stream_raw(
      **PARAMS,
      speed: :fast,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal("fast", @bodies[0]["speed"])
    refute(@bodies[1].key?("speed"))
    assert_equal("fallback-model", @bodies[1]["model"])
    assert_equal({"token" => "tok-1", "mode" => "best_effort"}, @bodies[1]["fallback_credit_token"])
  end

  def test_streaming_entry_that_sets_speed_overrides_it_on_the_hop
    stub_streams(refusal_stream("primary-model", token: "tok-1"), accept_stream("fallback-model", text: "ok"))
    client = make_client([{model: "fallback-model", speed: :standard}])

    client.beta.messages.stream_raw(
      **PARAMS,
      speed: :fast,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal("standard", @bodies[1]["speed"])
  end

  def test_streaming_entry_without_speed_keeps_the_original_on_the_hop
    stub_streams(refusal_stream("primary-model", token: "tok-1"), accept_stream("fallback-model", text: "ok"))
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.stream_raw(
      **PARAMS,
      speed: :fast,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal("fast", @bodies[1]["speed"])
  end

  def test_streaming_pinned_start_ignores_max_tokens_from_the_entry
    stub_streams(accept_stream("mid-model", text: "ok"))
    client = make_client([{model: "mid-model", max_tokens: 512}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    state.index = 0
    client.beta.messages.stream_raw(**PARAMS, request_options: {fallback_state: state}).to_a

    assert_equal("mid-model", @bodies[0]["model"])
    assert_equal(1024, @bodies[0]["max_tokens"])
  end

  def test_streaming_pinned_start_removes_speed_when_the_entry_sets_it_to_nil
    stub_streams(accept_stream("mid-model", text: "ok"))
    client = make_client([{model: "mid-model", speed: nil}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    state.index = 0
    client.beta.messages.stream_raw(**PARAMS, speed: :fast, request_options: {fallback_state: state}).to_a

    assert_equal("mid-model", @bodies[0]["model"])
    refute(@bodies[0].key?("speed"))
  end

  def test_streaming_pinned_start_applies_speed_from_the_entry
    stub_streams(accept_stream("mid-model", text: "ok"))
    client = make_client([{model: "mid-model", speed: :standard}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    state.index = 0
    client.beta.messages.stream_raw(**PARAMS, speed: :fast, request_options: {fallback_state: state}).to_a

    assert_equal("standard", @bodies[0]["speed"])
  end

  def test_streaming_hop_after_a_pinned_start_builds_on_the_pinned_request
    stub_streams(refusal_stream("mid-model", token: "tok-1"), accept_stream("last-model", text: "ok"))
    client = make_client([{model: "mid-model", speed: nil}, {model: "last-model"}])

    state = Anthropic::BetaFallbackState.new
    state.index = 0
    client.beta.messages.stream_raw(**PARAMS, speed: :fast, request_options: {fallback_state: state}).to_a

    assert_equal(%w[mid-model last-model], @bodies.map { _1["model"] })
    refute(@bodies[0].key?("speed"))
    refute(@bodies[1].key?("speed"))
  end

  def test_streaming_retries_once_without_prefill_on_400
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          body: refusal_stream("primary-model", token: "tok", partial_text: "p", has_prefill_claim: true)
        },
        {status: 400, headers: {"content-type" => "application/json"}, body: '{"error":"bad prefill"}'},
        {
          status: 200,
          headers: {"content-type" => "text/event-stream"},
          body: accept_stream("fallback-model", text: "ok")
        }
      )
    client = make_client([{model: "fallback-model"}])

    capture_io do
      client.beta.messages.stream_raw(
        **PARAMS,
        request_options: {fallback_state: Anthropic::BetaFallbackState.new}
      ).to_a
    end

    assert_equal(3, @bodies.length)
    assert(@bodies[1]["messages"].any? { _1["role"] == "assistant" })
    refute(@bodies[2]["messages"].any? { _1["role"] == "assistant" })
  end

  # — a rejected fast fallback is resent without `speed` —

  ERROR_TYPES = {
    400 => "invalid_request_error",
    429 => "rate_limit_error",
    500 => "api_error",
    529 => "overloaded_error"
  }.freeze

  def stub_sequence(*responses)
    stub_request(:post, "http://localhost/v1/messages")
      .with do |req|
      @bodies << JSON.parse(req.body)
      true
    end
      .to_return(*responses)
  end

  def json_response(body, status: 200)
    {status: status, headers: {"content-type" => "application/json"}, body: JSON.generate(body)}
  end

  def sse_response(body)
    {status: 200, headers: {"content-type" => "text/event-stream"}, body: body}
  end

  def error_response(status)
    json_response(
      {type: "error", error: {type: ERROR_TYPES.fetch(status), message: "rejected"}},
      status: status
    )
  end

  def refusal_response(method, model, token:)
    return sse_response(refusal_stream(model, token: token)) if method == :stream_raw
    json_response(refusal_body(model, fallback_credit_token: token))
  end

  def accept_response(method, model)
    return sse_response(accept_stream(model, text: "ok")) if method == :stream_raw
    json_response(message_body(model, content: [{type: "text", text: "ok"}]))
  end

  # @return [Hash{Symbol=>Object}] the `stop_reason` and text the caller received
  def send_message(method, client, **params)
    if method == :stream_raw
      events = client.beta.messages.stream_raw(**PARAMS, **params).to_a
      return {
        stop_reason: events.find { _1.type == :message_delta }.delta.stop_reason,
        text: events.select { _1.type == :content_block_delta }.map { _1.delta.text }.join
      }
    end
    message = client.beta.messages.create(**PARAMS, **params)
    {stop_reason: message.stop_reason, text: message.content.select { _1.type == :text }.map(&:text).join}
  end

  def resends_a_rejected_fast_hop_without_speed(method, status, speed)
    stub_sequence(
      refusal_response(method, "primary-model", token: "tok"),
      error_response(status),
      accept_response(method, "fallback-model")
    )
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new

    result = send_message(method, client, speed: speed, request_options: {fallback_state: state})

    assert_equal(%w[primary-model fallback-model fallback-model], @bodies.map { _1["model"] })
    assert_equal("fast", @bodies[1]["speed"])
    refute(@bodies[2].key?("speed"))
    assert_equal({"token" => "tok", "mode" => "best_effort"}, @bodies[2]["fallback_credit_token"])
    assert_equal(@bodies[1].except("speed"), @bodies[2])
    assert_equal({stop_reason: :end_turn, text: "ok"}, result)
    assert_equal(0, state.index)
  end

  def never_resends(method, entry:, params:, status:)
    stub_sequence(refusal_response(method, "primary-model", token: "tok"), error_response(status))
    client = make_client([{model: "fallback-model", **entry}])
    state = Anthropic::BetaFallbackState.new

    result = send_message(method, client, **params, request_options: {fallback_state: state})

    assert_equal(%w[primary-model fallback-model], @bodies.map { _1["model"] })
    assert_equal([params[:speed]&.to_s] * 2, @bodies.map { _1["speed"] })
    assert_equal(:refusal, result.fetch(:stop_reason))
    assert_nil(state.index)
  end

  def resends_a_fast_hop_only_once_then_skips_it(method)
    stub_sequence(
      refusal_response(method, "primary-model", token: "tok"),
      error_response(429),
      error_response(429),
      accept_response(method, "last-model")
    )
    client = make_client([{model: "mid-model"}, {model: "last-model"}])
    state = Anthropic::BetaFallbackState.new

    result = send_message(method, client, speed: :fast, request_options: {fallback_state: state})

    assert_equal(%w[primary-model mid-model mid-model last-model], @bodies.map { _1["model"] })
    assert_equal(["fast", "fast", nil, "fast"], @bodies.map { _1["speed"] })
    assert_equal({"token" => "tok", "mode" => "best_effort"}, @bodies[3]["fallback_credit_token"])
    assert_equal({stop_reason: :end_turn, text: "ok"}, result)
    assert_equal(1, state.index)
  end

  def resends_a_rejected_fast_pinned_start_without_speed(method)
    stub_sequence(error_response(429), accept_response(method, "fallback-model"))
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new
    state.index = 0

    result = send_message(method, client, speed: :fast, request_options: {fallback_state: state})

    assert_equal(%w[fallback-model fallback-model], @bodies.map { _1["model"] })
    assert_equal("fast", @bodies[0]["speed"])
    refute(@bodies[1].key?("speed"))
    assert_equal(@bodies[0].except("speed"), @bodies[1])
    assert_equal({stop_reason: :end_turn, text: "ok"}, result)
    assert_empty(Thread.current.thread_variable_get(:mock_sleep))
  end

  def surfaces_the_error_when_a_pinned_start_is_rejected_twice(method)
    stub_sequence(error_response(429), error_response(429))
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new
    state.index = 0

    assert_raises(Anthropic::Errors::RateLimitError) do
      send_message(method, client, speed: :fast, request_options: {fallback_state: state, max_retries: 0})
    end

    assert_equal(["fast", nil], @bodies.map { _1["speed"] })
  end

  def never_resends_a_rejected_fast_primary_request(method)
    stub_sequence(error_response(429))
    client = make_client([{model: "fallback-model"}])

    assert_raises(Anthropic::Errors::RateLimitError) do
      send_message(method, client, speed: :fast, request_options: {max_retries: 0})
    end

    assert_equal(["fast"], @bodies.map { _1["speed"] })
  end

  NOT_RESENT = {
    an_entry_that_sets_speed_to_fast: {entry: {speed: "fast"}, params: {speed: :fast}, status: 429},
    a_request_without_speed: {entry: {}, params: {}, status: 429},
    a_standard_request: {entry: {}, params: {speed: :standard}, status: 429},
    a_fast_hop_rejected_with_400: {entry: {}, params: {speed: :fast}, status: 400},
    a_fast_hop_rejected_with_500: {entry: {}, params: {speed: :fast}, status: 500}
  }.freeze

  RESEND_SCENARIOS = [
    :resends_a_fast_hop_only_once_then_skips_it,
    :resends_a_rejected_fast_pinned_start_without_speed,
    :surfaces_the_error_when_a_pinned_start_is_rejected_twice,
    :never_resends_a_rejected_fast_primary_request
  ].freeze

  [:create, :stream_raw].each do |method|
    [429, 529].product([:fast, "fast"]).each do |status, speed|
      define_method(:"test_#{method}_resends_a_#{speed.class}_fast_hop_rejected_with_#{status}") do
        resends_a_rejected_fast_hop_without_speed(method, status, speed)
      end
    end
    NOT_RESENT.each do |name, scenario|
      define_method(:"test_#{method}_never_resends_#{name}") { never_resends(method, **scenario) }
    end
    RESEND_SCENARIOS.each do |scenario|
      define_method(:"test_#{method}_#{scenario}") { send(scenario, method) }
    end
  end

  def test_releases_the_rejected_fast_response_before_resending
    stub_sequence(accept_response(:create, "fallback-model"))
    released = false
    reject_fast = lambda do |req, nxt|
      next nxt.call(req) unless req.body.key?(:speed)
      body = Anthropic::Internal::Util.fused_enum([error_response(429).fetch(:body)]) { released = true }
      Anthropic::APIResponse.new(**error_response(429), body: body, request: req)
    end
    client = make_client([{model: "fallback-model"}])
    state = Anthropic::BetaFallbackState.new
    state.index = 0

    client.beta.messages.create(
      **PARAMS,
      speed: :fast,
      request_options: {fallback_state: state, middleware: [reject_fast]}
    )

    assert_equal(1, @bodies.length)
    assert(released)
  end

  def test_streaming_resend_without_speed_keeps_the_prefill
    stub_sequence(
      sse_response(
        refusal_stream("primary-model", token: "tok", partial_text: "partial ", has_prefill_claim: true)
      ),
      error_response(429),
      accept_response(:stream_raw, "fallback-model")
    )
    client = make_client([{model: "fallback-model"}])

    client.beta.messages.stream_raw(
      **PARAMS,
      speed: :fast,
      request_options: {fallback_state: Anthropic::BetaFallbackState.new}
    ).to_a

    assert_equal(3, @bodies.length)
    assert_equal(
      {"role" => "assistant", "content" => [{"type" => "text", "text" => "partial "}]},
      @bodies[2]["messages"].last
    )
    assert_equal(@bodies[1].except("speed"), @bodies[2])
  end

  {
    stays_without_speed_when_the_prefill_is_then_dropped: [
      [429, 400],
      [{speed: true, prefill: true}, {speed: false, prefill: true}, {speed: false, prefill: false}]
    ],
    resends_without_speed_after_the_prefill_was_dropped: [
      [400, 429],
      [{speed: true, prefill: true}, {speed: true, prefill: false}, {speed: false, prefill: false}]
    ]
  }.each do |name, (statuses, hops)|
    define_method(:"test_streaming_hop_#{name}") do
      stub_sequence(
        sse_response(
          refusal_stream("primary-model", token: "tok", partial_text: "partial ", has_prefill_claim: true)
        ),
        *statuses.map { error_response(_1) },
        accept_response(:stream_raw, "fallback-model")
      )
      client = make_client([{model: "fallback-model"}])
      state = Anthropic::BetaFallbackState.new

      result = nil
      capture_io do
        result = send_message(:stream_raw, client, speed: :fast, request_options: {fallback_state: state})
      end

      assert_equal(%w[primary-model] + (%w[fallback-model] * 3), @bodies.map { _1["model"] })
      sent = @bodies.drop(1).map do
        {speed: _1.key?("speed"), prefill: _1["messages"].last["role"] == "assistant"}
      end
      assert_equal(hops, sent)
      assert_equal({stop_reason: :end_turn, text: "partial ok"}, result)
      assert_equal(0, state.index)
    end
  end

  # — as constructor middleware on the clients that sign with SigV4 —

  SIGV4_CLIENTS = {
    aws: [
      Anthropic::AWSClient,
      {workspace_id: "ws-test-123"},
      "https://aws-external-anthropic.us-east-1.api.aws/v1/messages"
    ],
    bedrock_mantle: [
      Anthropic::BedrockMantleClient,
      {},
      "https://bedrock-mantle.us-east-1.api.aws/anthropic/v1/messages"
    ]
  }.freeze

  SIGV4_CLIENTS.to_a.product([:create, :stream_raw]).each do |(name, (client_class, opts, url)), method|
    define_method(:"test_#{method}_on_the_#{name}_client_falls_back_and_signs_each_request") do
      sent = []
      stub_request(:post, url)
        .with { sent << _1 }
        .to_return(
          refusal_response(method, "primary-model", token: "tok"),
          accept_response(method, "claude-sonnet-5")
        )
      client = client_class.new(
        aws_access_key: "my-aws-access",
        aws_secret_access_key: "my-aws-secret",
        aws_region: "us-east-1",
        middleware: [Anthropic::BetaRefusalFallbackMiddleware.new([{model: "claude-sonnet-5"}])],
        **opts
      )

      result = send_message(method, client, request_options: {fallback_state: Anthropic::BetaFallbackState.new})

      assert_equal({stop_reason: :end_turn, text: "ok"}, result)
      assert_equal(%w[primary-model claude-sonnet-5], sent.map { JSON.parse(_1.body)["model"] })
      sent.each do |req|
        assert_match(/^AWS4-HMAC-SHA256 Credential=my-aws-access/, req.headers.fetch("Authorization"))
        assert_equal(Digest::SHA256.hexdigest(req.body), req.headers["X-Amz-Content-Sha256"])
      end
    end
  end
end
