# frozen_string_literal: true

require "tempfile"

require_relative "../test_helper"
require_relative "support/resumed_turns"

class Anthropic::Test::Helpers::AutoResumeTest < Minitest::Test
  extend Minitest::Serial
  include Anthropic::Test::ResumedTurns

  def call(*middleware, max_retries: 2, base_url: "http://localhost", **params)
    middleware = [auto_resume(max_resumes: 3)] if middleware.empty?
    messages = client(*middleware, max_retries:, base_url:).beta.messages
    return messages.create(**PARAMS, **params) unless @streams

    @events = []
    stream = messages.stream(**PARAMS, **params)
    stream.each { @events << _1 }
    stream.accumulated_message
  end

  def test_joins_text_cut_twice
    in_both_ways do
      serve_turn(
        timeout("T1", THINKING, LONG, cut: 6),
        Reply.new("max_tokens", LONG, token: "T2", cut: 12, replayed: 6),
        done(LONG, replayed: 12)
      )
      seen = []
      message = call(auto_resume(should_resume: ->(context) { seen << context }))

      assert_equal([THINKING, LONG], dump(message.content))
      assert_equal([["T1", [assistant(THINKING)]], ["T2", [assistant(THINKING)]]], resumes)
      assert_equal(
        [["m1", "r1", "T1", 5], ["m2", "r2", "T2", 10]],
        seen.map { [_1.message.id, _1.request_id, token_of(_1.message), _1.message.usage.output_tokens] }
      )
      assert_equal([{type: "incomplete_text", text: "Take t"}], dump(seen.first.message.incomplete_content))
      assert_equal([{server_timeout: 0}, {server_timeout: 1, max_tokens: 0}], seen.map(&:resumes_taken))
      assert_equal(
        [30, 15, 3],
        [message.usage.input_tokens, message.usage.output_tokens, message.usage.iterations.length]
      )
    end
    assert_equal(LONG[:text], @events.filter_map { _1.text if _1.type == :text && !_1.replayed }.join)
  end

  def test_a_block_can_replace_a_cut_block_of_the_same_response
    @streams = true
    cut = done.block_events(0, THINKING, [["pl", false]], incomplete: true)
    serve(sse(*done(LONG).events(1).insert(1, *cut)))

    assert_equal([LONG], dump(call.content))
  end

  def test_a_resumed_stream_that_ends_in_a_cut_block_stops_it
    @streams = true
    serve_turn(timeout("T1", LONG, cut: 6), timeout(nil, LONG, cut: 12, replayed: 6))
    call
    stop = @events.find { _1.type == :content_block_stop }

    assert_equal([true, "Take three s"], [stop.incomplete, stop.content_block.text])
  end

  def test_a_resumed_stream_that_ends_early_keeps_the_text_so_far
    @streams = true
    progress = {type: "message_delta", delta: {stop_reason: nil}, usage: {output_tokens: 2}}
    serve_turn(timeout("T1", LONG, cut: 6), sse(*done(LONG, replayed: 6).events(2)[...-3], progress))

    assert_equal([LONG], dump(call.content))
  end

  def test_resumes_a_stream_with_several_message_deltas
    @streams = true
    progress = {type: "message_delta", delta: {stop_reason: nil}, usage: {output_tokens: 2}}
    serve(*[timeout("T1"), done].map { sse(*_1.events(1).insert(-3, progress)) })
    message = call

    assert_equal([:end_turn, 10], [message.stop_reason, message.usage.output_tokens])
    assert_equal(2, @events.count { _1.type == :message_delta })
  end

  def test_a_resumed_stream_forwards_metadata_from_its_hidden_start
    @streams = true
    dropped = {type: "thinking_dropped", path: "messages.1.content.0", reason: "model_binding_mismatch"}
    events = done.events(2)
    events.first[:message][:input_transformations] = [dropped]
    serve_turn(timeout("T1", THINKING), sse(*events))
    message = call

    assert_equal([dropped], dump(message.input_transformations.to_a))
    assert_equal([dropped], dump(@events[-2].input_transformations.to_a))
  end

  def test_a_resumed_whole_message_keeps_its_context_metadata
    @streams = true
    edit = {type: "clear_tool_uses_20250919", cleared_input_tokens: 150, cleared_tool_uses: 2}
    whole = done.message(2).merge(context_management: {applied_edits: [edit]})
    serve_turn(timeout("T1"), sse({type: "message_start", message: whole}, {type: "message_stop"}))
    message = call

    assert_equal([edit], dump(message.context_management&.applied_edits.to_a))
    assert_equal([edit], dump(@events[-2].context_management&.applied_edits.to_a))
  end

  def test_a_resumed_stream_keeps_replacement_metadata_on_the_last_delta
    @streams = true
    events = done.events(2)
    events.first[:message][:input_transformations] = [
      {type: "thinking_dropped", path: "messages.1.content.0", reason: "model_binding_mismatch"}
    ]
    events[-2][:input_transformations] = []
    progress = {type: "message_delta", delta: {stop_reason: nil}, usage: {output_tokens: 2}}
    serve_turn(timeout("T1", THINKING), sse(*events.insert(-3, progress)))
    message = call

    assert_equal([nil, []], @events.select { _1.type == :message_delta }.map(&:input_transformations))
    assert_equal([], message.input_transformations)
  end

  def test_a_resumed_response_can_arrive_whole_in_message_start
    @streams = true
    tool_use = {type: "tool_use", id: "a", name: "read", input: {path: "one"}}
    whole = Reply.new("tool_use", tool_use, container: CONTAINER).message(2)
    serve_turn(timeout("T1", SEARCH), sse({type: "message_start", message: whole}, {type: "message_stop"}))
    message = call

    assert_equal([SEARCH, tool_use], dump(message.content))
    assert_equal([:tool_use, "c1", 10], [message.stop_reason, message.container.id, message.usage.output_tokens])
  end

  def test_resumes_with_blocks_of_an_unknown_type
    blocks = [
      {type: "new_thinking", signature: "S"},
      {type: "new_tool_use", id: "a", name: "read", input: {path: "one"}}
    ]
    in_both_ways do
      serve_turn(timeout("T1", *blocks), done)
      call

      assert_equal([["T1", [assistant(*blocks)]]], resumes)
    end
  end

  def test_deltas_of_an_unknown_type_pass_through_unaccumulated
    @streams = true
    block = {type: "new_thinking", thinking: "plan"}
    deltas = [{thinking: "x"}, {estimated_tokens: 1}].map do
      {type: "content_block_delta", index: 0, delta: {type: "new_delta", **_1}}
    end
    serve(*[timeout("T1", block), done(THINKING)].map { sse(*_1.events(1).insert(2, *deltas)) })

    assert_equal([block, THINKING], dump(call.content))
    assert_equal([["T1", [assistant(block)]]], resumes)
    assert_equal([0, 0, 1, 1], @events.select { _1 in {delta: {type: "new_delta"}} }.map(&:index))
  end

  def test_should_resume_declines_or_raises
    in_both_ways do
      serve_turn(timeout("T1"))

      assert_equal("T1", token_of(call(auto_resume(should_resume: ->(_) { false }))))

      start_over
      serve_turn(timeout("T1"), done)
      error = Anthropic::Errors::APIConnectionError.new(url: URI(URL))
      assert_raises(error.class) { call(auto_resume(should_resume: ->(_) { raise error })) }

      assert_equal(1, bodies.length)
    end
  end

  def test_usage_lists_the_iterations_of_each_response
    unnamed = {type: "message", model: nil}
    fallback = {type: "fallback_message", model: "other"}
    replies = [
      ["a", timeout("T1"), [{type: "message", model: "x"}, unnamed]],
      ["b", timeout("T2"), nil],
      ["other", done, [unnamed, {type: "message", model: "m"}, {type: "compaction", model: nil}, fallback]]
    ]
    in_both_ways do
      served = replies.map do |model, reply, iterations|
        parts = @streams ? reply.events(1) : [reply.message(1)]
        (parts.first[:message] || parts.first)[:model] = model
        parts[@streams ? -2 : 0][:usage][:iterations] = iterations
        @streams ? sse(*parts) : json(*parts)
      end
      serve(*served)

      assert_equal(["x", "a", "b", "m", "m", nil, "other"], call.usage.iterations.map { _1[:model]&.to_s })
    end
  end

  def test_enables_resumption
    {
      {messages: [{role: :user, content: [{type: :tool_result, tool_use_id: "a"}]}]} => {type: "enabled"},
      {messages: [USER, assistant(SEARCH)]} => nil,
      {request_options: {extra_body: {"thread" => {"type" => "create"}}}} => nil,
      {resumption: {type: :disabled}} => {type: "disabled"},
      {request_options: {extra_body: {"resumption" => {"type" => "disabled"}}}} => {type: "disabled"}
    }.each do |params, sent|
      start_over
      serve_turn(done)
      call(**params)

      assert_equal([sent], bodies.map { _1[:resumption] })
    end
  end

  def test_other_endpoints_pass_through
    serve_turn(done)
    client(auto_resume(max_resumes: 3)).messages.create(**PARAMS)
    refute_includes(bodies.last, :resumption)

    start_over
    serve(json({input_tokens: 1}), url: "#{URL}/count_tokens")
    client(auto_resume(max_resumes: 3)).beta.messages.count_tokens(model: "m", messages: [USER])
    refute_includes(betas(0), RESUMPTION_BETA)
  end

  def test_a_redirect_that_drops_the_body_passes_through
    serve({status: 303, headers: {"Location" => URL}})
    stub_request(:get, URL).to_return(status: 405)

    assert_equal(405, assert_raises(Anthropic::Errors::APIStatusError) { call }.status)
  end

  def test_a_container_keeps_its_skills
    serve_turn(Reply.new("pause_turn", SEARCH, token: "P", container: CONTAINER), done)
    call(container: {skills: []})

    assert_equal({skills: [], id: "c1"}, bodies.last[:container])
  end

  def test_a_resume_builds_on_a_string_keyed_extra_body
    serve_turn(timeout("T1", container: CONTAINER), done)
    call(request_options: {extra_body: {"container" => {"skills" => []}, "messages" => [USER]}})

    assert_equal([{skills: [], id: "c1"}, [USER, assistant(text("a"))]], bodies.last.values_at(:container, :messages))
  end

  def test_every_request_sends_an_open_file
    retry_once = ->(req, nxt) { nxt.call(req).then { nxt.call(req) } }
    serve_turn(api_error(529), timeout("T1"), done)
    File.open(__FILE__) { call(retry_once, auto_resume(max_resumes: 3), messages: [user([document(_1)])]) }

    assert_equal([user_wire([document(File.read(__FILE__))])] * 3, bodies.map { _1[:messages].first })
  end

  def test_a_write_after_sending_an_open_file_appends
    serve_turn(timeout("T1"), done)
    Tempfile.create do |file|
      File.write(file, "hello world")
      call(messages: [user([document(file)])])
      file.write("NEW")
      file.close

      assert_equal("hello worldNEW", File.read(file.path))
    end
  end

  def test_a_dropped_stream_only_raises_before_message_stop
    @streams = true
    error = Anthropic::Errors::APIConnectionError.new(url: URI(URL))
    drop = lambda do |req, nxt|
      nxt.call(req).wrap_body { Anthropic::Internal::Util.fused_enum(_1.chain(Enumerator.new { raise error })) }
    end
    serve_turn(timeout("T1"), done, sse(*done.events(3)[...-1]))

    assert_equal(:end_turn, call(auto_resume(max_resumes: 3), drop).stop_reason)
    assert_raises(error.class) { call(auto_resume(max_resumes: 3), drop) }
  end

  def test_a_stream_error_has_the_url_that_was_requested
    @streams = true
    provider = ->(req, nxt) { nxt.call(req.with(url: URI(URL))) }
    [[], [timeout("T1")]].each do |earlier|
      start_over
      serve_turn(*earlier, sse({type: "error", error: {type: "overloaded_error"}}))
      error = assert_raises(Anthropic::Errors::APIStatusError) do
        call(auto_resume(max_resumes: 3), provider, base_url: "http://client.test")
      end

      assert_equal(URL, error.url.to_s)
    end
  end

  def test_each_resume_has_the_retries_of_the_client
    in_both_ways do
      serve_turn(timeout("T1"), api_error(529), timeout("T2"), :drop, :drop)
      assert_raises(Anthropic::Errors::APIConnectionError) { call(max_retries: 1) }

      assert_equal(%w[0 0 1 0 1], @requests.map { _1[:headers]["X-Stainless-Retry-Count"] })
    end
  end

  def test_a_resume_sends_the_current_credentials
    tokens = %w[old new]
    credentials = ->(**) { Anthropic::Credentials::AccessToken.new(token: tokens.shift, expires_at: Time.now.to_i) }
    serve_turn(timeout("T1"), done)
    client(auto_resume(max_resumes: 3), api_key: nil, credentials:).beta.messages.create(**PARAMS)

    assert_equal(["Bearer old", "Bearer new"], @requests.map { _1[:headers]["Authorization"] })
    assert_equal(betas(0), betas(1))
  end

  def test_a_resume_keeps_the_url_and_credential_of_an_earlier_middleware
    gateway = lambda do |req, nxt|
      nxt.call(req.with(url: URI(URL), headers: {**req.headers, "authorization" => "Bearer gateway"}))
    end
    in_both_ways do
      serve_turn(timeout("T1"), api_error(529), done)
      call(gateway, auto_resume(max_resumes: 3), base_url: "http://client.test")

      assert_equal(["Bearer gateway"] * 3, @requests.map { _1[:headers]["Authorization"] })
    end
  end

  def test_a_resume_after_a_redirect_to_another_origin_sends_no_credential
    stub_request(:post, "http://client.test/v1/messages").to_return(status: 307, headers: {"Location" => URL})
    serve_turn(timeout("T1"), done)
    foundry = Anthropic::FoundryClient.new(
      base_url: "http://client.test",
      azure_ad_token_provider: -> { "token" },
      middleware: [auto_resume(max_resumes: 3)]
    )
    foundry.beta.messages.create(**PARAMS)

    assert_equal([nil, nil], @requests.map { _1[:headers]["Authorization"] })
  end

  def test_closing_the_stream_closes_the_response
    closed = 0
    body = Anthropic::Internal::Util.fused_enum([""].each) { closed += 1 }
    headers = {"content-type" => "text/event-stream"}
    server = ->(_, _) { Anthropic::APIResponse.new(status: 200, headers:, body:) }
    client(auto_resume(max_resumes: 3), server).beta.messages.stream_raw(**PARAMS).close

    assert_equal(1, closed)
  end

  def test_closing_the_stream_while_a_resume_is_sent_ends_it
    @streams = true
    serve_turn(timeout("T1", LONG, cut: 6), done(LONG, replayed: 6))
    stream = nil
    close = ->(req, nxt) { nxt.call(req).tap { stream&.close } }
    stream = client(auto_resume(max_resumes: 3), close).beta.messages.stream(**PARAMS)

    assert_equal("Take t", stream.accumulated_text)
  end
end
