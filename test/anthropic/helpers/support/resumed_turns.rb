# frozen_string_literal: true

require_relative "served_messages"

module Anthropic::Test::ResumedTurns
  include Anthropic::Test::ServedMessages

  RESUMPTION_BETA = "resumption-2026-10-08"
  USER = {role: "user", content: "hi"}.freeze
  PARAMS = {model: "m", max_tokens: 8000, messages: [USER].freeze}.freeze
  CONTAINER = {id: "c1", expires_at: "2026-01-01T00:00:00Z", skills: nil}.freeze
  THINKING = {type: "thinking", thinking: "plan", signature: "S"}.freeze
  SEARCH = {type: "server_tool_use", id: "srvtoolu_1", name: "web_search", input: {query: "q"}}.freeze
  LONG = {type: "text", text: "Take three steps."}.freeze

  class Reply
    TOKEN_STOP_REASONS = %w[max_tokens server_timeout pause_turn].freeze

    def initialize(stop_reason, *blocks, token: nil, cut: nil, replayed: 0, container: nil)
      @blocks = blocks
      @cut = cut
      @replayed = replayed
      @container = container
      details = {type: stop_reason}
      if TOKEN_STOP_REASONS.include?(stop_reason)
        details[:resumption] = token ? {type: "available", token: token} : {type: "unavailable"}
      end
      @stop = {stop_reason: stop_reason, stop_sequence: nil, stop_details: details}
    end

    def message(number)
      *content, last = @blocks
      incomplete = []
      if @cut
        field = delta_field(last)
        item = {
          **last.except(:input, :signature).transform_keys(id: :tool_use_id),
          type: "incomplete_#{last[:type]}",
          field => streamed(last)[...@cut]
        }
        incomplete = [item]
      else
        content << last
      end
      {
        **envelope(number),
        **@stop,
        content: content,
        incomplete_content: incomplete,
        container: @container,
        usage: {input_tokens: 10, output_tokens: 5}
      }
    end

    def events(number)
      blocks = @blocks.each_with_index.flat_map do |block, index|
        cut = @cut if index == @blocks.length - 1
        value = streamed(block)[...cut]
        split = index.zero? ? @replayed : 0
        block_events(index, block, [[value[...split], true], [value[split..], false]], incomplete: !cut.nil?)
      end
      [
        {type: "message_start", message: envelope(number)},
        *blocks,
        {type: "message_delta", delta: {**@stop, container: @container}, usage: {output_tokens: 5}},
        {type: "message_stop"}
      ]
    end

    def block_events(index, block, parts, incomplete: false)
      field = delta_field(block)
      start = {**block, **(field == :partial_json ? {input: {}} : {field => ""}.slice(*block.keys))}
      start[:signature] = "" if block.key?(:signature)
      type = field == :partial_json ? "input_json_delta" : "#{field}_delta"
      deltas = parts.flat_map do |part, replayed|
        part.scan(/.{1,4}/m).map { [{:type => type, field => _1}, replayed] }
      end
      if block.key?(:signature) && !incomplete
        deltas << [{type: "signature_delta", signature: block[:signature]}, false]
      end
      [
        {type: "content_block_start", index: index, content_block: start},
        *deltas.map { |delta, replayed| {type: "content_block_delta", index:, replayed:, delta:} },
        {type: "content_block_stop", index: index, incomplete: incomplete}
      ]
    end

    private

    def delta_field(block) = block.key?(:input) ? :partial_json : block[:type].to_sym

    def streamed(block) = block.key?(:input) ? block[:input].to_json : block[delta_field(block)].to_s

    def envelope(number)
      {
        id: "m#{number}",
        type: "message",
        role: "assistant",
        model: "m",
        content: [],
        incomplete_content: [],
        stop_reason: nil,
        stop_sequence: nil,
        stop_details: nil,
        usage: {input_tokens: 10, output_tokens: 1}
      }
    end
  end

  def text(value) = {type: "text", text: value}

  def document(data) = {type: "document", source: {type: "text", media_type: "text/plain", data:}}

  def timeout(token, *blocks, **)
    Reply.new("server_timeout", *(blocks.empty? ? [text("a")] : blocks), token: token, **)
  end

  def done(*blocks, **) = Reply.new("end_turn", *(blocks.empty? ? [text("end")] : blocks), **)

  def assistant(*blocks) = {role: "assistant", content: blocks}

  def api_error(status, **error)
    {**json({type: "error", error: {type: "api_error", message: "x", **error}}), status:}
  end

  def in_both_ways
    [false, true].each do |streams|
      start_over
      @streams = streams
      yield
    end
  end

  def serve_turn(*steps)
    serve(
      *steps.each_with_index.map do |step, index|
        response =
          case step
          in Reply if !@streams then json(step.message(index + 1))
          in Reply then sse(*step.events(index + 1))
          else next step
          end
        {**response, headers: {**response[:headers], "Request-Id" => "r#{index + 1}"}}
      end
    )
  end

  def auto_resume(**) = Anthropic::BetaAutoResumeMiddleware.new(**)

  def client(*middleware, **)
    Anthropic::Client.new(base_url: "http://localhost", api_key: "test-key", middleware: middleware, **)
  end

  def resumes = bodies.drop(1).map { [_1.dig(:resumption, :token), _1[:messages].drop(1)] }

  def token_of(message) = message.stop_details.resumption[:token]

  def dump(blocks) = blocks.map { JSON.parse(_1.to_json, symbolize_names: true).compact }
end
