# frozen_string_literal: true

require_relative "../test_helper"
require_relative "support/resumed_turns"

class Anthropic::Test::Helpers::ResumptionTest < Minitest::Test
  extend Minitest::Serial
  include Anthropic::Test::ResumedTurns

  BY_HAND = {betas: [RESUMPTION_BETA], resumption: {type: :enabled}}.freeze
  CALL_A = {type: "tool_use", id: "a", name: "read", input: {path: "one"}}.freeze
  CALL_B = {type: "tool_use", id: "b", name: "read", input: {path: "two-two"}}.freeze

  class Read < Anthropic::BaseTool
    class ReadInput < Anthropic::BaseModel
      required :path, String
    end

    input_schema ReadInput

    def initialize(ran)
      super()
      @ran = ran
    end

    def call(input)
      @ran << input.path
      "ok"
    end
  end

  def tool_runner(*middleware, **) = client(*middleware).beta.messages.tool_runner(**PARAMS, **)

  def thread(*middleware, **)
    client(*middleware).beta.messages.thread(model: "m", max_tokens: 8000, **)
  end

  def send_message(thread, *messages, **params)
    return thread.send_message(*messages, **params) unless @streams

    thread.stream(*messages, **params).accumulated_message
  end

  def run_tools(*middleware, replies, **params)
    in_both_ways do
      [{}, {thread: false}].each do |threading|
        start_over
        serve_turn(*replies)
        ran = []
        run_to_the_end(tool_runner(*middleware, tools: [Read.new(ran)], **params, **threading))
        yield(ran)
      end
    end
  end

  def run_to_the_end(runner) = @streams ? runner.run_until_finished : runner.each_message { nil }

  def not_found = api_error(404, type: "not_found_error", details: {error_code: "thread_not_found"})

  def tokens = bodies.map { _1.dig(:resumption, :token) }

  def headers(name) = @requests.map { _1.fetch(:headers)[name] }

  def credentials(user)
    {
      mcp_servers: [{type: :url, name: "docs", url: "https://example.com", authorization_token: user}],
      user_profile_id: user,
      billing_policy: {type: :billing_policy, bill_to: user},
      workspace_id: user,
      request_options: {extra_headers: {"X-User" => user}}
    }
  end

  def test_a_runner_continues_each_pause
    replies = [Reply.new("pause_turn", SEARCH, token: "P"), Reply.new("pause_turn", SEARCH), done]
    sent = [{type: "enabled"}, {type: "enabled", token: "P"}, {type: "disabled"}]
    run_tools(replies, **BY_HAND) { assert_equal(sent, bodies.map { _1[:resumption] }) }
  end

  def test_a_runner_stops_at_max_resumes
    run_tools(auto_resume(max_resumes: 0), [Reply.new("pause_turn", SEARCH, token: "P"), done]) do
      assert_equal(1, bodies.length)
    end
  end

  def test_a_runner_resumes_before_it_changes_tools_or_compacts
    [-> { _1.remove_tools("other") }, :compact_before_next_turn].each do |change|
      start_over
      serve_turn(timeout("T1", CALL_A), Reply.new("tool_use", CALL_B))
      ran = []
      thread = thread(tools: [Read.new(ran)], **BY_HAND)
      thread.send_message(USER)
      thread.tool_runner.tap(&change).next_message

      assert_equal([%w[one two-two], [nil, "T1"]], [ran, tokens])

      start_over
      serve_turn(Reply.new("pause_turn", SEARCH), done)
      thread = thread(resumption: {type: :disabled})
      thread.send_message(USER)
      thread.tool_runner.tap(&change).next_message

      assert_empty(bodies[1][:messages])
    end
  end

  def test_a_runner_resumes_after_a_stream_was_left_before_it_changes_tools_or_compacts
    @streams = true
    [-> { _1.remove_tools("other") }, :compact_before_next_turn].each do |change|
      start_over
      serve_turn(timeout("T1"), done, done)
      thread = thread(**BY_HAND)
      send_message(thread, USER)
      thread.stream.text.first
      thread.tool_runner.tap(&change).enum_for(:each_streaming).first

      assert_equal([[nil, "T1", "T1"], [USER, assistant(text("a"))]], [tokens, bodies.last[:messages]])
    end
  end

  def test_a_runner_does_not_run_the_calls_of_a_stream_that_was_left
    @streams = true
    serve_turn(timeout("T1"), done(CALL_A, LONG), Reply.new("tool_use", CALL_B), done)
    ran = []
    thread = thread(messages: [USER], tools: [Read.new(ran)], **BY_HAND)
    runner = thread.tool_runner
    runner.each_streaming do |stream|
      message = stream.accumulated_message
      next unless message.stop_reason == :server_timeout

      runner.feed_messages(assistant(*message.content))
      runner.remove_tools("other")
      thread.stream.text.first
    end

    assert_equal([%w[two-two], [nil, "T1", "T1", nil]], [ran, tokens])
  end

  def test_a_runner_leaves_out_earlier_cache_breakpoints_after_a_stream_was_left
    @streams = true
    serve_turn(done, done, done)
    thread = thread(messages: [{role: "user", content: [{**LONG, cache_control: {type: "ephemeral"}}]}])
    send_message(thread)
    thread.stream(USER).text.first
    run_to_the_end(thread.tool_runner)

    assert_equal([{role: "user", content: [LONG]}, assistant(text("end")), USER], bodies.last[:messages])
  end

  def test_a_runner_sends_a_rewound_file_after_a_stream_was_left
    @streams = true
    serve_turn(done, done, done)
    File.open(__FILE__) do |file|
      thread = thread(messages: [{role: "user", content: [document(file)]}])
      send_message(thread)
      thread.stream(USER).text.first
      file.rewind
      run_to_the_end(thread.tool_runner)
    end

    assert_equal([document(File.read(__FILE__))], bodies.last[:messages].first[:content])
  end

  def test_a_runner_resumes_a_fed_reply_before_it_changes_tools_or_compacts
    [-> { _1.remove_tools("other") }, :compact_before_next_turn].each do |change|
      start_over
      serve_turn(timeout("T1"), done)
      runner = tool_runner(thread: false, **BY_HAND)
      runner.each_message do |message|
        break unless message.stop_reason == :server_timeout

        runner.tap(&change).feed_messages(assistant(*message.content))
      end

      assert_equal([nil, "T1"], tokens)
    end
  end

  def test_a_runner_resumes_a_fed_reply_whose_tool_changes_its_input
    serve_turn(timeout("T1", CALL_A), done)
    tool = Read.new([])
    tool.define_singleton_method(:parse) { |input| {path: "/#{input[:path]}"} }
    runner = tool_runner(tools: [tool], thread: false, **BY_HAND)
    runner.each_message { runner.feed_messages(assistant(*_1.content)) if _1.stop_reason == :server_timeout }

    assert_equal([nil, "T1"], tokens)
  end

  def test_a_runner_compacts_a_cut_reply_only_if_it_ends_in_text
    {THINKING => 1, SEARCH => 1, text("a") => 2}.each do |block, requests|
      start_over
      serve_turn(timeout(nil, block, LONG, cut: 6), done)
      runner = tool_runner(thread: false, **BY_HAND)
      capture_io { runner.each_message { runner.compact_before_next_turn } }

      assert_equal(requests, bodies.length)
    end
  end

  def test_a_runner_compacts_a_cut_reply_that_a_message_follows
    serve_turn(timeout(nil, THINKING, LONG, cut: 6), done)
    thread = thread(messages: [USER], **BY_HAND)
    runner = thread.tool_runner.tap(&:next_message)
    thread.append(USER)
    capture_io { runner.tap(&:compact_before_next_turn).next_message }

    assert_equal([{type: "summarize"}, [USER, assistant(THINKING), USER]], bodies.last.values_at(:compaction, :messages))
  end

  def test_a_runner_retries_a_resume_with_the_same_token
    [-> { tool_runner(thread: false) }, -> { thread.tap { _1.send_message(USER) }.tool_runner }].each do |build|
      start_over
      serve_turn(Reply.new("pause_turn", SEARCH, token: "P"), timeout("T1"), done)
      runner = build.call
      runner.each_message do |message|
        next unless message.stop_reason == :server_timeout

        runner.remove_tools("other")
        runner.params.update(max_tokens: 9000, messages: runner.params[:messages].dup)
      end

      assert_equal([nil, "P", "P"], tokens)
    end
  end

  def test_a_runner_given_a_token_runs_the_calls_of_the_paused_turn
    params = {messages: [USER, assistant(CALL_A)], resumption: {type: :enabled, token: "T"}}
    run_tools([Reply.new("tool_use", CALL_B), done], **params) do |ran|
      assert_equal([%w[one two-two], ["T", nil]], [ran, tokens])
    end
  end

  def test_a_runner_given_a_token_sends_it_again_on_a_retry
    params = {messages: [USER, assistant(CALL_A)], resumption: {type: :enabled, token: "T"}}
    [{}, {thread: false}].each do |threading|
      start_over
      serve_turn(timeout("T1"), Reply.new("tool_use", CALL_B), done)
      ran = []
      runner = tool_runner(tools: [Read.new(ran)], **params, **threading)
      runner.each_message { runner.params[:messages] = params[:messages].dup if _1.stop_reason == :server_timeout }

      assert_equal([%w[one two-two], ["T", "T", nil]], [ran, tokens])
    end
  end

  def test_an_empty_send_continues_at_the_cap
    in_both_ways do
      serve_turn(timeout("T1"), timeout("T2", text("b")), timeout("T3", text("c")), done)
      thread = thread(auto_resume(max_resumes: 1))
      first = send_message(thread, USER, speed: :fast)

      assert_equal(["T2", "m2", 10], [token_of(first), first.id, first.usage.output_tokens])
      assert_equal(%w[user assistant], thread.messages.map { _1[:role].to_s })

      second = send_message(thread)
      assert_equal(["m4", [text("c"), text("end")]], [second.id, dump(second.content)])
      assert_equal(["fast"] * 4, bodies.map { _1[:speed] })
      assert_equal([nil, "m1", "m2", "m3"], bodies.map { _1.dig(:thread, :previous_message_id) })
    end
  end

  def test_a_resume_keeps_the_cache_breakpoints_of_its_turn
    cached = {role: "user", content: [{**text("hi"), cache_control: {type: "ephemeral"}}]}
    serve_turn(done, timeout("T1"), done)
    thread = thread(**BY_HAND)
    2.times { thread.send_message(cached) }
    thread.fork.send_message

    assert_equal([{role: "user", content: [text("hi")]}, cached], bodies[2][:messages].values_at(0, 2))
  end

  def test_an_empty_send_keeps_the_beta_of_a_pause_without_a_token
    serve_turn(Reply.new("pause_turn", SEARCH), done)
    thread = thread()
    thread.send_message(USER, **BY_HAND)
    thread.send_message

    assert_equal({type: "disabled"}, bodies[1][:resumption])
    assert_includes(betas(1), RESUMPTION_BETA)
  end

  def test_resumption_given_as_a_model
    serve_turn(Reply.new("pause_turn", SEARCH, token: "P"), done)
    thread = thread(**BY_HAND)
    thread.send_message(USER)
    thread.send_message(resumption: Anthropic::Beta::BetaResumptionDisabled.new)

    assert_equal({type: "disabled"}, bodies[1][:resumption])
  end

  def test_a_token_set_in_the_block_of_a_runner_is_sent
    serve_turn(timeout("T1"), done)
    runner = tool_runner(**BY_HAND)
    runner.each_message do |message|
      next unless message.stop_reason == :server_timeout

      runner.params[:messages] = [USER, assistant(text("merged"))]
      runner.params[:resumption] = {type: :enabled, token: "T1"}
    end

    assert_equal([nil, "T1"], tokens)
  end

  def test_a_thread_takes_the_reply_of_a_middleware_that_sends_no_request
    reply = done(text("cached"))
    cache = lambda do |request, _|
      served = @streams ? sse(*reply.events(1)) : json(reply.message(1))
      headers = served[:headers].transform_keys(&:downcase)
      Anthropic::APIResponse.new(status: 200, headers:, body: [served[:body]], raw: nil, request:)
    end

    in_both_ways do
      assert_equal([text("cached")], dump(send_message(thread(auto_resume(max_resumes: 3), cache), USER).content))
    end
  end

  def test_a_call_starts_over_after_a_failed_resume
    in_both_ways do
      serve_turn(timeout("T1", CALL_A, CALL_B, cut: 5, container: CONTAINER), api_error(401), done)
      thread = thread(auto_resume(max_resumes: 3))
      assert_raises(Anthropic::Errors::AuthenticationError) { send_message(thread, USER, system_: "A") }

      assert_equal(@streams ? %w[user assistant] : [], thread.messages.map { _1[:role].to_s })
      @streams ? send_message(thread) : send_message(thread, USER)
      assert_equal({**bodies[0], container: "c1"}, bodies[2])
    end
  end

  def test_a_given_token_goes_with_no_new_message_after_a_failed_resume
    [[[], "T"], [[USER], nil]].each do |messages, token|
      in_both_ways do
        serve_turn(timeout("T1"), api_error(401), api_error(401), done)
        thread = thread(auto_resume(max_resumes: 3), messages: [USER], resumption: {type: :enabled, token: "T"})

        assert_raises(Anthropic::Errors::AuthenticationError) { send_message(thread, *messages) }
        assert_raises(Anthropic::Errors::AuthenticationError) { send_message(thread, USER) }
        send_message(thread, *messages)

        assert_equal(["T", "T1", nil, token], tokens)
      end
    end
  end

  def test_a_tool_change_does_not_wait_for_a_given_token_that_is_left_out
    serve_turn(timeout("T1"), api_error(401), done)
    runner = tool_runner(auto_resume(max_resumes: 3), resumption: {type: :enabled, token: "T"})
    assert_raises(Anthropic::Errors::AuthenticationError) { runner.next_message }

    runner.feed_messages(USER)
    runner.remove_tools("other")
    runner.next_message

    assert_equal([nil, "system"], [tokens.last, bodies.last.dig(:messages, -1, :role)])
  end

  def test_a_runner_drops_a_given_token_for_a_message_appended_after_a_failed_resume
    serve_turn(timeout("T1"), api_error(401), timeout("T2"), api_error(401), done)
    thread = thread(auto_resume(max_resumes: 3), messages: [USER], resumption: {type: :enabled, token: "T"})
    runner = thread.tool_runner
    assert_raises(Anthropic::Errors::AuthenticationError) { runner.next_message }

    thread.append(USER)
    runner.remove_tools("other")
    assert_raises(Anthropic::Errors::AuthenticationError) { runner.next_message }
    runner.next_message

    assert_equal(%w[user user system], bodies[2][:messages].map { _1[:role] })
    assert_equal(["T", "T1", nil, "T2", nil], tokens)
  end

  def test_a_file_is_sent_again_after_a_failed_resume
    in_both_ways do
      serve_turn(timeout("T1"), api_error(401), api_error(401), done)
      thread = thread(auto_resume(max_resumes: 3))
      File.open(__FILE__) do |file|
        thread.append(user([document(file)]))
        2.times { assert_raises(Anthropic::Errors::AuthenticationError) { send_message(thread) } }
      end
      send_message(thread)

      assert_equal([[user_wire([document(File.read(__FILE__))])]] * 2, bodies.last(2).map { _1[:messages] })
    end
  end

  def test_a_tool_change_after_a_failed_resume_leaves_out_the_partial_reply_and_earlier_cache_breakpoints
    @streams = true
    serve_turn(done, timeout("T1"), api_error(401), done)
    thread = thread(auto_resume(max_resumes: 3))
    send_message(thread, {role: "user", content: [{**LONG, cache_control: {type: "ephemeral"}}]})
    assert_raises(Anthropic::Errors::AuthenticationError) { send_message(thread, USER) }

    run_to_the_end(thread.tool_runner.tap { _1.remove_tools("other") })

    assert_equal([{role: "user", content: [LONG]}, assistant(text("end")), USER], bodies.last[:messages][...-1])
  end

  def test_a_stop_can_be_resumed_after_a_later_turn_is_resumed_and_refused
    in_both_ways do
      serve_turn(timeout("A1"), timeout("A2"), timeout("B1"), Reply.new("refusal", text("b")), done)
      thread = thread(auto_resume(max_resumes: 1))
      send_message(thread, USER, max_tokens: 9000)
      send_message(thread, USER, max_tokens: 7000)

      send_message(thread)

      assert_equal(["A2", 9000], [tokens.last, bodies.last[:max_tokens]])
    end
  end

  def test_thread_not_found_on_a_resume_right_after_a_replay_stops_threading
    in_both_ways do
      serve_turn(done, not_found, timeout("T1"), not_found, done)
      thread = thread(auto_resume(max_resumes: 1), unsupported_request_behavior: :continue_unthreaded)
      2.times { send_message(thread, USER) }

      assert_equal(["create", "continue", nil], bodies.last(3).map { _1.dig(:thread, :type) })
      assert_equal([nil, "T1", "T1"], tokens.last(3))
    end
  end

  def test_an_update_during_a_turn_applies_to_the_next_one
    @streams = true
    serve_turn(timeout("T1"), done, done)
    thread = thread(auto_resume(max_resumes: 3))
    stream = thread.stream(USER)
    thread.update(model: "other")
    stream.until_done
    send_message(thread, USER)

    assert_equal(%w[m m other], bodies.map { _1[:model] })
  end

  def test_a_resume_keeps_credentials_and_headers_unless_they_are_replaced
    bob = credentials("bob")
    {
      -> { send_message(_1) } => ["alice"],
      -> { send_message(_1.fork) } => ["alice"],
      -> { run_to_the_end(_1.tool_runner) } => ["alice", nil],
      -> { send_message(_1, **bob) } => ["bob"],
      ->(thread) { send_message(thread.tap { _1.update(**bob) }) } => ["bob"],
      ->(thread) { run_to_the_end(thread.tool_runner.tap { _1.params.update(bob) }) } => %w[bob bob],
      -> { send_message(_1, USER) } => [nil]
    }.each do |call, users|
      in_both_ways do
        serve_turn(timeout("T1"), timeout("T2"), Reply.new("tool_use", CALL_A), done)
        thread = thread(auto_resume(max_resumes: 1), tools: [Read.new([])])
        send_message(thread, USER, **credentials("alice"))
        call.call(thread)

        expected = ["alice", "alice", *users]
        [[:mcp_servers, 0, :authorization_token], [:billing_policy, :bill_to]].each do |path|
          assert_equal(expected, bodies.map { _1.dig(*path) })
        end
        %w[Anthropic-User-Profile-Id Anthropic-Workspace-Id X-User].each { assert_equal(expected, headers(_1)) }
      end
    end
  end

  def test_inspect_leaves_out_the_credentials_kept_for_a_resume
    serve_turn(timeout("T"))
    thread = thread()
    thread.send_message(USER, **credentials("alice"))

    refute_includes(thread.inspect, "alice")
  end

  def test_a_resume_keeps_no_other_request_option
    serve_turn(timeout("T"), done)
    thread = thread()
    thread.send_message(USER, request_options: {extra_body: {user: "alice"}})
    thread.send_message

    assert_equal([[nil, "T"], ["alice", nil]], [tokens, bodies.map { _1[:user] }])
  end

  def test_a_runner_does_not_resume_with_a_request_option_that_was_removed
    serve_turn(Reply.new("pause_turn", SEARCH, token: "P"), done)
    runner = tool_runner(**credentials("alice"))
    runner.each_message { runner.params.delete(:request_options) }

    assert_equal([[nil, "P"], ["alice", nil]], [tokens, headers("X-User")])
  end

  def test_a_fallback_credit_token_is_not_sent_again_after_a_pause
    serve_turn(Reply.new("pause_turn", SEARCH), done)
    thread = thread(**BY_HAND)
    thread.send_message(USER, resumption: {type: :disabled}, fallback_credit_token: "credit")
    thread.send_message

    assert_equal(["credit", nil], bodies.map { _1[:fallback_credit_token] })
  end

  def test_call_only_fields_are_up_to_date
    known = <<~FIELDS.split
      betas billing_policy cache_control compaction container context_management diagnostics fallback_credit_token
      fallbacks inference_geo max_tokens mcp_servers messages metadata model output_config output_format
      request_options resumption server_timeout_minutes service_tier speed stop_sequences system_ thinking thread
      tool_choice tools user_profile_id workspace_id
    FIELDS

    assert_equal(
      known,
      Anthropic::Beta::MessageCreateParams.known_fields.keys.map(&:to_s).sort,
      "If a resume must not send a new field again, mark it as stale in `start_turn`. Then update this list"
    )
  end

  def test_an_update_after_a_stop_replaces_the_fields_it_names
    serve_turn(timeout("T"), api_error(401), done, done)
    thread = thread()
    thread.update(model: "earlier")
    thread.send_message(USER, model: "other", max_tokens: 9000)
    fork = thread.fork
    thread.update(max_tokens: 8000)
    assert_raises(Anthropic::Errors::AuthenticationError) { thread.send_message }
    [thread, fork].each(&:send_message)

    assert_equal([9000, 8000, 8000, 9000], bodies.map { _1[:max_tokens] })
    assert_equal(["other"] * 4, bodies.map { _1[:model] })
  end

  def test_an_update_during_a_call_replaces_its_fields_from_the_next_call
    @streams = true
    serve_turn(timeout("T1"), timeout("T2"), done)
    thread = thread(auto_resume(max_resumes: 1))
    stream = thread.stream(USER, max_tokens: 9000)
    thread.update(max_tokens: 10_000, request_options: {extra_headers: {"X-User" => "bob"}})
    stream.until_done
    send_message(thread)

    assert_equal([[9000, 9000, 10_000], [nil, nil, "bob"]], [bodies.map { _1[:max_tokens] }, headers("X-User")])
  end

  def test_the_params_of_a_runner_replace_the_fields_they_change
    serve_turn(timeout("T1"), timeout("T2", container: CONTAINER), done)
    thread = thread(**BY_HAND)
    thread.send_message(USER, model: "other", max_tokens: 9000, container: {skills: []})
    runner = thread.tool_runner
    runner.params = {**runner.params, max_tokens: 10_000}
    runner.each_message { runner.feed_messages(assistant(*_1.content)) if _1.stop_reason == :server_timeout }

    assert_equal(["other", 10_000, {skills: [], id: "c1"}], bodies[2].values_at(:model, :max_tokens, :container))
  end

  def test_a_resume_keeps_a_container_id_named_after_the_stop
    [
      [{container: "mine"}, {}, "mine"],
      [{}, {container: {id: "mine"}}, {id: "mine"}],
      [{}, {container: {skills: []}}, {skills: [], id: "c1"}],
      [{}, {}, "c1"]
    ].each do |updated, passed, expected|
      start_over
      serve_turn(timeout("T", container: CONTAINER), done)
      thread = thread(container: "earlier")
      thread.send_message(USER)
      thread.update(**updated)
      thread.send_message(**passed)

      assert_equal(expected, bodies[1][:container])
    end
  end

  def test_an_update_to_the_container_of_the_stop_keeps_its_skills
    ["c1", {id: "c1"}].each do |container|
      start_over
      serve_turn(timeout("T", container: CONTAINER), done)
      thread = thread()
      thread.send_message(USER, container: {skills: []})
      thread.update(container:)
      thread.send_message

      assert_equal({skills: [], id: "c1"}, bodies[1][:container])
    end
  end

  def test_a_runner_keeps_a_container_id_named_after_the_stop
    pause = Reply.new("pause_turn", SEARCH, token: "P", container: CONTAINER)
    [{}, {thread: false}].each do |threading|
      start_over
      serve_turn(pause, pause, done)
      runner = tool_runner(**threading)
      runner.each_message { runner.params[:container] = "mine" }

      assert_equal([nil, "mine", "c1"], bodies.map { _1[:container] })
    end
  end

  def test_a_stream_left_in_a_resume_keeps_the_text_so_far
    @streams = true
    serve_turn(timeout("T1"), done(text("b"), text("c")), done)
    thread = thread(auto_resume(max_resumes: 3))
    stream = thread.stream(USER)
    stream.text.each { break if _1 == "b" }
    stream.close
    send_message(thread, USER)

    assert_equal(
      [{type: "create"}, {type: "enabled"}, [USER, assistant(text("a"), text("b")), USER]],
      bodies[2].values_at(:thread, :resumption, :messages)
    )
  end

  def test_a_stream_left_in_a_resume_keeps_the_token_it_started_from
    @streams = true
    serve_turn(timeout("T1"), timeout("T2"), timeout("T3"), done(text("b")), done)
    thread = thread(auto_resume(max_resumes: 1))
    send_message(thread, USER)
    thread.stream.text.each { break if _1 == "b" }
    send_message(thread)

    assert_equal([nil, "T1", "T2", "T3", "T2"], tokens)
  end

  def test_a_new_message_after_a_stream_was_left_drops_a_given_token
    @streams = true
    [[[], "T", "T"], [[USER], "T", nil], [[USER], "other", "other"]].each do |messages, token, sent|
      start_over
      serve_turn(done, done)
      thread = thread(messages: [USER, assistant(text("a"))], resumption: {type: :enabled, token: "T"})
      thread.stream.text.first
      thread.update(resumption: {type: :enabled, token:})
      send_message(thread, *messages)

      assert_equal(["T", sent], tokens)
    end
  end

  def test_a_runner_runs_the_calls_of_the_whole_turn
    replies = [timeout("T1", CALL_A, CALL_B, cut: 5), Reply.new("tool_use", CALL_B, replayed: 5), done]
    run_tools(auto_resume(max_resumes: 3), replies) { assert_equal(%w[one two-two], _1) }
  end

  def test_a_runner_sends_an_open_file_from_a_tool
    file = ->(&blk) { File.open(__FILE__, &blk) }
    pipe = ->(&blk) { IO.popen(["cat", __FILE__]) { blk.call(Anthropic::FilePart.new(_1, filename: "a")) } }
    [{}, {thread: false}, BY_HAND].product([file, pipe]) do |threading, source|
      start_over
      serve_turn(Reply.new("tool_use", CALL_A), done)
      tool = Read.new([])
      runner = tool_runner(tools: [tool], **threading)
      source.call do |data|
        result = [document(data)]
        tool.define_singleton_method(:call) { |_| result }
        run_to_the_end(runner)
      end

      assert_equal([document(File.read(__FILE__))], bodies.dig(1, :messages, -1, :content, 0, :content))
    end
  end

  def test_a_thread_sends_an_open_file_after_a_reply
    serve_turn(done, done)
    thread = thread()
    thread.send_message(USER)
    runner = thread.tool_runner
    File.open(__FILE__) do |file|
      thread.append(user([document(file)]))
      run_to_the_end(runner)
    end

    assert_equal([user_wire([document(File.read(__FILE__))])], bodies.last[:messages])
  end

  def test_a_runner_sends_an_open_file_in_a_replaced_history
    serve_turn(Reply.new("tool_use", CALL_A), done)
    runner = tool_runner(tools: [Read.new([])])
    runner.next_message
    File.open(__FILE__) do |file|
      runner.params = {**runner.params, messages: [user([document(file)])]}
      run_to_the_end(runner)
    end

    assert_equal([user_wire([document(File.read(__FILE__))])], bodies.last[:messages])
  end

  def test_a_resume_that_sends_the_history_sends_an_open_file_again
    serve_turn(timeout("T1"), not_found, done)
    File.open(__FILE__) { thread(auto_resume(max_resumes: 3)).send_message(user([document(_1)])) }

    assert_equal(user_wire([document(File.read(__FILE__))]), bodies.dig(2, :messages, 0))
  end

  def test_a_resume_by_hand_sends_a_file_that_was_closed_since
    serve_turn(timeout("T1"), not_found, done)
    thread = thread(**BY_HAND)
    File.open(__FILE__) { thread.send_message(user([document(_1)])) }
    thread.send_message

    assert_equal(user_wire([document(File.read(__FILE__))]), bodies.dig(2, :messages, 0))
  end

  def test_a_staged_file_is_read_again_after_a_failed_call
    serve_turn(api_error(400), done)
    thread = thread(**BY_HAND)
    File.open(__FILE__) do |file|
      file.read
      thread.append(user([document(file)]))
      assert_raises(Anthropic::Errors::BadRequestError) { thread.send_message }
      file.rewind
      thread.send_message
    end

    assert_equal([user_wire([document(File.read(__FILE__))])], bodies.last[:messages])
  end

  def test_a_runner_starts_over_after_a_failed_resume
    in_both_ways do
      serve_turn(
        timeout("T1", CALL_A, CALL_B, cut: 5),
        api_error(401),
        Reply.new("tool_use", CALL_B),
        done
      )
      ran = []
      runner = tool_runner(
        auto_resume(max_resumes: 3),
        messages: [USER, assistant(text("a"))],
        resumption: {type: :enabled, token: "T"},
        tools: [Read.new(ran)]
      )
      assert_raises(Anthropic::Errors::AuthenticationError) { run_to_the_end(runner) }
      run_to_the_end(runner)

      assert_equal(bodies[0], bodies[2])
      assert_equal(%w[two-two], ran)
    end
  end
end
