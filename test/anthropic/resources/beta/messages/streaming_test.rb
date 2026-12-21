# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Messages::StreamingTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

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
    @client = Anthropic::Client.new(base_url: "http://localhost", api_key: "test-key")
  end

  def teardown
    WebMock.reset!
    super
  end

  def stub_streaming_response(response_body)
    stub_request(:post, "http://localhost/v1/messages")
      .with(
        headers: {
          "Accept" => "text/event-stream",
          "Content-Type" => "application/json"
        }
      )
      .to_return(
        status: 200,
        headers: {"Content-Type" => "text/event-stream"},
        body: response_body
      )
  end

  def compaction_params
    {
      max_tokens: 1024,
      messages: [{content: "Hello", role: :user}],
      model: :"claude-sonnet-4-20250514"
    }
  end

  def tool_input_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_tool","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"tool_use","id":"tool_use_1","name":"get_weather","input":{}}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":"{\\"location\\":"}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":"\\"San Francisco\\"}"}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"tool_use","stop_sequence":null},"usage":{"output_tokens":10}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def tool_params
    {
      max_tokens: 1024,
      messages: [{content: "What is the weather in San Francisco?", role: :user}],
      model: :"claude-sonnet-4-20250514",
      tools: [
        {
          name: "get_weather",
          description: "Get the current weather",
          input_schema: {
            type: "object",
            properties: {location: {type: "string"}},
            required: ["location"]
          }
        }
      ]
    }
  end

  def test_accumulated_message_decodes_tool_use_input
    stub_streaming_response(tool_input_sse_response)

    stream = @client.beta.messages.stream(**tool_params)

    message = stream.accumulated_message

    # The finished block carries the decoded object, like the non-streaming
    # message — not the raw partial-JSON buffer the input_json events expose.
    assert_pattern do
      message => {
        content: [{type: :tool_use, input: {location: "San Francisco"}}]
      }
    end
  end

  class GetWeatherInput < Anthropic::BaseModel
    required :location, String
  end

  # tool_input_sse_response, whose tool_use block also carries the fields a toolset
  # member's does, and one this SDK version does not model.
  def toolset_member_tool_use_sse_response
    tool_input_sse_response.sub(
      '"input":{}}',
      '"input":{},"toolset_name":"fake_toolset","caller":{"type":"direct"},"field_from_a_later_version":"kept"}'
    )
  end

  def test_accumulated_message_keeps_every_field_of_a_parsed_tool_use_block
    stub_streaming_response(toolset_member_tool_use_sse_response)

    stream = @client.beta.messages.stream(
      **tool_params,
      tools: [{name: "get_weather", input_schema: GetWeatherInput}]
    )

    block = stream.accumulated_message.content.first

    assert_equal("San Francisco", block.parsed.location)
    assert_equal("fake_toolset", block.toolset_name)
    assert_equal(:direct, block.caller_.type)
    assert_equal("kept", block[:field_from_a_later_version])
  end

  def json_text_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_json","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":""}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"{\\"location\\":\\"San Francisco\\"}"}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":10}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def test_accumulated_message_keeps_a_parsed_text_block_readable
    stub_streaming_response(json_text_sse_response)

    stream = @client.beta.messages.stream(**compaction_params, output_config: {format: GetWeatherInput})

    block = stream.accumulated_message.content.first

    assert_equal("San Francisco", block.parsed.location)
    assert_nil(block.citations)
    refute_operator(block.to_h, :key?, :citations)
  end

  def test_closing_an_unread_stream_closes_the_raw_stream
    stub_streaming_response(tool_input_sse_response)
    client = Anthropic::Client.new(base_url: "http://localhost", api_key: "test-key", open_telemetry: false)

    stream = client.beta.messages.stream(**tool_params)
    stream.close

    assert_empty(stream.instance_variable_get(:@raw_stream).to_a)
    assert_empty(stream.to_a)
  end

  # A server-tool turn: the server_tool_use input streams in as input_json_delta
  # chunks like a client tool's, and its result block arrives whole (no deltas).
  def server_tool_use_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_srvtool","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":25,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"server_tool_use","id":"srvtoolu_1","name":"web_search","input":{}}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":"{\\"query\\":"}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":" \\"Anthropic Claude\\"}"}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: content_block_start
      data: {"type":"content_block_start","index":1,"content_block":{"type":"web_search_tool_result","tool_use_id":"srvtoolu_1","content":[{"type":"web_search_result","url":"https://example.com/claude","title":"Claude by Anthropic","encrypted_content":"EqgfCioIBBgCIiQ3YmU4Mjc2Zi1kNjJlLTQ=","page_age":"January 15, 2025"}]}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":1}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":34}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def test_accumulated_message_decodes_server_tool_use_input
    stub_streaming_response(server_tool_use_sse_response)

    message = @client.beta.messages.stream(**compaction_params).accumulated_message

    # The streamed input must land on the server_tool_use block just as it does
    # for tool_use, matching the non-streaming message.
    assert_pattern do
      message => {
        content: [
          {type: :server_tool_use, name: :web_search, input: {query: "Anthropic Claude"}},
          {type: :web_search_tool_result, tool_use_id: "srvtoolu_1", content: [{url: "https://example.com/claude"}]}
        ]
      }
    end
  end

  # An MCP connector turn: mcp_tool_use input also streams in as input_json_delta.
  def mcp_tool_use_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_mcptool","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":25,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"mcp_tool_use","id":"mcptoolu_1","name":"echo","server_name":"example","input":{}}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":"{\\"text\\": "}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"input_json_delta","partial_json":"\\"hi\\"}"}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: content_block_start
      data: {"type":"content_block_start","index":1,"content_block":{"type":"mcp_tool_result","tool_use_id":"mcptoolu_1","is_error":false,"content":[{"type":"text","text":"hi"}]}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":1}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":20}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def test_accumulated_message_decodes_mcp_tool_use_input
    stub_streaming_response(mcp_tool_use_sse_response)

    json_events = []
    stream = @client.beta.messages.stream(**compaction_params)
    stream.each do |event|
      json_events << event if event.type == :input_json
    end

    assert_equal("{\"text\": \"hi\"}", json_events.last.snapshot)
    assert_pattern do
      stream.accumulated_message => {
        content: [
          {type: :mcp_tool_use, name: "echo", server_name: "example", input: {text: "hi"}},
          {type: :mcp_tool_result, tool_use_id: "mcptoolu_1", is_error: false}
        ]
      }
    end
  end

  def test_stream_sends_workspace_id_as_header
    stub_streaming_response(compaction_sse_response)

    @client.beta.messages.stream(**compaction_params, workspace_id: "wrkspc_req").until_done

    assert_requested(:post, "http://localhost/v1/messages") do |req|
      assert_equal("wrkspc_req", req.headers["Anthropic-Workspace-Id"])
      refute(JSON.parse(req.body).key?("workspace_id"))
      true
    end
  end

  def test_compaction_streaming
    stub_streaming_response(compaction_sse_response)

    compaction_events = []
    stream = @client.beta.messages.stream(**compaction_params)

    stream.each do |event|
      compaction_events << event if event.type == :compaction
    end

    assert_equal(1, compaction_events.length)
    assert_equal("Summary of the conversation so far.", compaction_events.first.content)
  end

  def test_compaction_accumulated_message
    stub_streaming_response(compaction_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    assert_equal(1, message.content.length)
    content_block = message.content[0]
    assert_equal(:compaction, content_block.type)
    assert_equal("Summary of the conversation so far.", content_block.content)
    assert_nil(content_block.encrypted_content)
    # as in the non-streaming message: a key the API left out is not sent back as null
    assert_equal({type: :compaction, content: "Summary of the conversation so far."}, content_block.to_h)
  end

  def test_compaction_accumulated_message_carries_encrypted_content
    stub_streaming_response(compaction_sse_response(content: "Summary.", encrypted_content: "opaque"))

    content_block = @client.beta.messages.stream(**compaction_params).accumulated_message.content[0]

    assert_equal("Summary.", content_block.content)
    assert_equal("opaque", content_block.encrypted_content)
  end

  def test_failed_compaction_streaming
    stub_streaming_response(compaction_sse_response(content: nil))

    stream = @client.beta.messages.stream(**compaction_params)
    compaction_events = stream.select { _1.type == :compaction }
    content_block = stream.accumulated_message.content[0]

    assert_equal(1, compaction_events.length)
    assert_nil(compaction_events.first.content)
    assert_nil(content_block.content)
    assert_nil(content_block.encrypted_content)
    assert_equal({type: :compaction, content: nil}, content_block.to_h)
  end

  def test_fallback_accumulated_message_model
    stub_streaming_response(fallback_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    assert_equal("claude-fallback-model-b", message.model.to_s)
    assert_equal(2, message.content.length)
    fallback_block = message.content[0]
    assert_equal(:fallback, fallback_block.type)
    assert_equal("claude-requested-model-a", fallback_block.from.model.to_s)
    assert_equal("claude-fallback-model-b", fallback_block.to.model.to_s)
  end

  def test_accumulated_message_carries_context_management_and_container
    stub_streaming_response(context_management_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    # context_management rides on the message_delta event itself, and the container
    # only ever arrives on message_delta — neither is present on message_start.
    assert_equal(1, message.context_management.applied_edits.length)
    applied_edit = message.context_management.applied_edits.first
    assert_equal(:clear_tool_uses_20250919, applied_edit.type)
    assert_equal(150, applied_edit.cleared_input_tokens)
    assert_equal("container_beta", message.container.id)
    assert_equal(9, message.usage.output_tokens_details.thinking_tokens)
  end

  def context_management_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_ctx","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Hi."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","context_management":{"applied_edits":[{"type":"clear_tool_uses_20250919","cleared_input_tokens":150,"cleared_tool_uses":2}]},"delta":{"stop_reason":"end_turn","stop_sequence":null,"container":{"id":"container_beta","expires_at":"2025-01-01T00:00:00Z"}},"usage":{"output_tokens":15,"output_tokens_details":{"thinking_tokens":9}}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def test_accumulated_message_replaces_input_transformations_from_message_delta
    stub_streaming_response(input_transformations_delta_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    # The list on message_delta (a mid-stream fallback) replaces the one from message_start.
    assert_equal(1, message.input_transformations.length)
    transformation = message.input_transformations.first
    assert_equal(:thinking_dropped, transformation.type)
    assert_equal("messages.1.content.0", transformation.path)
    assert_equal(:model_binding_mismatch, transformation.reason)
  end

  def test_accumulated_message_keeps_input_transformations_when_message_delta_omits_them
    stub_streaming_response(input_transformations_start_only_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    assert_equal(1, message.input_transformations.length)
    assert_equal(:prefix_binding_mismatch, message.input_transformations.first.reason)
  end

  def test_accumulated_message_clears_input_transformations_on_empty_message_delta_list
    stub_streaming_response(input_transformations_empty_delta_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    # An empty list on message_delta still replaces the non-empty one from message_start.
    assert_empty(message.input_transformations)
  end

  def message_stream(events)
    raw_events = events.map do
      Anthropic::Internal::Type::Converter.coerce(Anthropic::Models::BetaRawMessageStreamEvent, _1)
    end
    raw_stream = Struct.new(:events, :status, :headers) { def each(&blk) = events.each(&blk) }
    Anthropic::Streaming::MessageStream.new(raw_stream: raw_stream.new(raw_events, 200, {}))
  end

  def test_deltas_of_an_unknown_type_pass_through_unaccumulated
    known = context_management_sse_response.scan(/^data: (.+)$/).flatten.map do
      JSON.parse(_1, symbolize_names: true)
    end
    unknown = {type: "content_block_delta", index: 0, delta: {type: "unknown_delta", text: "x"}}
    stream = message_stream(known.dup.insert(2, unknown))

    assert_equal(message_stream(known).map(&:type).insert(2, :content_block_delta), stream.map(&:type))
    assert_equal(message_stream(known).accumulated_message.to_h, stream.accumulated_message.to_h)
  end

  def test_events_of_an_unknown_type_pass_through_unaccumulated
    known = context_management_sse_response.scan(/^data: (.+)$/).flatten.map do
      JSON.parse(_1, symbolize_names: true)
    end
    expected_types = message_stream(known).map(&:type)
    expected_message = message_stream(known).accumulated_message.to_h

    [
      {note: "x"},
      {usage: {input_tokens: 1, output_tokens: 2}},
      {index: 0, delta: {type: "text_delta", text: "unknown"}},
      {message: {id: "msg_unknown"}}
    ].product((0..known.length).to_a) do |fields, position|
      stream = message_stream(known.dup.insert(position, {type: "unknown_event", **fields}))
      types = stream.map(&:type)

      assert_equal(1, types.count("unknown_event"))
      assert_equal(expected_types, types - ["unknown_event"])
      assert_equal(expected_message, stream.accumulated_message.to_h)
    end
  end

  def resumption_stream(*block_events)
    message = {
      id: "msg_1",
      type: "message",
      role: "assistant",
      content: [],
      incomplete_content: [],
      model: "model-a",
      usage: {input_tokens: 1, output_tokens: 1}
    }
    events = [{type: "message_start", message:}, *block_events, {type: "message_stop"}]
    stub_streaming_response(events.map { "event: #{_1[:type]}\ndata: #{_1.to_json}\n\n" }.join)
    @client.beta.messages.stream(**compaction_params, resumption: {type: :enabled})
  end

  def replayed_text_stream
    resumption_stream(
      {type: "content_block_start", index: 0, content_block: {type: "text", text: ""}},
      {type: "content_block_delta", index: 0, delta: {type: "text_delta", text: "old "}, replayed: true},
      {type: "content_block_delta", index: 0, delta: {type: "text_delta", text: "new"}, replayed: false},
      {type: "content_block_stop", index: 0, incomplete: false}
    )
  end

  def test_incomplete_block_stops_in_its_incomplete_form
    stream = resumption_stream(
      {
        type: "content_block_start",
        index: 0,
        content_block: {type: "tool_use", id: "a", name: "get_weather", input: {}}
      },
      {type: "content_block_delta", index: 0, delta: {type: "input_json_delta", partial_json: '{"loc'}},
      {type: "content_block_stop", index: 0, incomplete: true},
      {type: "content_block_start", index: 0, content_block: {type: "text", text: ""}},
      {type: "content_block_stop", index: 0, incomplete: false}
    )

    stop = stream.grep(Anthropic::Streaming::ContentBlockStopEvent).first

    assert_pattern do
      stop => {incomplete: true, content_block: {type: :incomplete_tool_use, tool_use_id: "a", partial_json: '{"loc'}}
    end
    refute_includes(stop.content_block.to_h, :id)
    assert_empty(stream.accumulated_message.incomplete_content)
  end

  def test_incomplete_block_of_an_unknown_type_is_left_out
    message = resumption_stream(
      {type: "content_block_start", index: 0, content_block: {type: "new_text", text: ""}},
      {type: "content_block_stop", index: 0, incomplete: true}
    ).accumulated_message

    assert_equal([[], []], [message.content, message.incomplete_content])
  end

  def test_incomplete_block_types_are_all_handled
    assert_equal(
      [
        :incomplete_mcp_tool_use,
        :incomplete_server_tool_use,
        :incomplete_text,
        :incomplete_thinking,
        :incomplete_tool_use
      ],
      Anthropic::Beta::BetaIncompleteContentBlock::Type.values.sort,
      "handle a new type in MessageStream#incomplete_content, then list it here"
    )
  end

  def test_text_skips_replayed_text
    stream = replayed_text_stream

    assert_equal(["new"], stream.text.to_a)
    assert_equal("old new", stream.accumulated_text)
  end

  def test_events_carry_replayed
    events = replayed_text_stream.grep(Anthropic::Streaming::TextEvent)

    assert_equal([["old ", true], ["new", false]], events.map { [_1.text, _1.replayed] })
  end

  def test_message_delta_fields_are_all_handled_by_accumulate_event
    # tripwire: handle a new field in MessageStream#accumulate_event, then list it here
    assert_equal(
      [:context_management, :delta, :input_transformations, :type, :usage],
      Anthropic::Models::Beta::BetaRawMessageDeltaEvent.known_fields.keys.sort
    )
    assert_equal(
      [:container, :stop_details, :stop_reason, :stop_sequence],
      Anthropic::Models::Beta::BetaRawMessageDeltaEvent::Delta.known_fields.keys.sort
    )
    assert_equal(
      [
        :cache_creation_input_tokens,
        :cache_read_input_tokens,
        :fallback_credit,
        :input_tokens,
        :iterations,
        :output_tokens,
        :output_tokens_details,
        :server_tool_use
      ],
      Anthropic::Models::Beta::BetaMessageDeltaUsage.known_fields.keys.sort
    )
  end

  def input_transformations_delta_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_transform_delta","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"input_transformations":[{"type":"thinking_dropped","path":"messages.1.content.0","reason":"prefix_binding_mismatch"}],"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Hi."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","input_transformations":[{"type":"thinking_dropped","path":"messages.1.content.0","reason":"model_binding_mismatch"}],"delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def input_transformations_start_only_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_transform_start","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"input_transformations":[{"type":"thinking_dropped","path":"messages.1.content.0","reason":"prefix_binding_mismatch"}],"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Hi."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def input_transformations_empty_delta_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_transform_empty","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"input_transformations":[{"type":"thinking_dropped","path":"messages.1.content.0","reason":"prefix_binding_mismatch"}],"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Hi."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","input_transformations":[],"delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def test_accumulated_message_carries_fallback_credit_usage
    stub_streaming_response(fallback_credit_sse_response)

    stream = @client.beta.messages.stream(**compaction_params)
    message = stream.accumulated_message

    # message_delta usage is authoritative; the redemption outcome must survive
    # accumulation like the other usage fields.
    assert_pattern do
      message.usage => {
        output_tokens: 15,
        fallback_credit: {status: {type: :redeemed}}
      }
    end
  end

  def fallback_credit_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_credit","type":"message","role":"assistant","content":[],"model":"claude-fallback-model-b","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Hi."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15,"fallback_credit":{"status":{"type":"redeemed"}}}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def fallback_sse_response
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_fallback","type":"message","role":"assistant","content":[],"model":"claude-requested-model-a","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"fallback","from":{"model":"claude-requested-model-a"},"to":{"model":"claude-fallback-model-b"}}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: content_block_start
      data: {"type":"content_block_start","index":1,"content_block":{"type":"text","text":"","citations":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":1,"delta":{"type":"text_delta","text":"Hello from the fallback."}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":1}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end

  def compaction_sse_response(delta = {content: "Summary of the conversation so far."})
    <<~SSE
      event: message_start
      data: {"type":"message_start","message":{"id":"msg_compaction","type":"message","role":"assistant","content":[],"model":"claude-sonnet-4-20250514","stop_reason":null,"stop_sequence":null,"usage":{"input_tokens":10,"output_tokens":1}}}

      event: content_block_start
      data: {"type":"content_block_start","index":0,"content_block":{"type":"compaction","content":null}}

      event: content_block_delta
      data: {"type":"content_block_delta","index":0,"delta":#{{type: :compaction_delta, **delta}.to_json}}

      event: content_block_stop
      data: {"type":"content_block_stop","index":0}

      event: message_delta
      data: {"type":"message_delta","delta":{"stop_reason":"end_turn","stop_sequence":null},"usage":{"output_tokens":15}}

      event: message_stop
      data: {"type":"message_stop"}

    SSE
  end
end
