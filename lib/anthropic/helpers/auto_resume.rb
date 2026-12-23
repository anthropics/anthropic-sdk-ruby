# frozen_string_literal: true

module Anthropic
  # Describes a turn that stopped early, for `should_resume` to decide whether to resume it.
  class BetaAutoResumeContext
    # @return [Anthropic::Models::Beta::BetaMessage] the turn so far, with its `stop_reason` and `usage`
    attr_reader :message

    # @return [Anthropic::APIRequest] the request that started the turn
    attr_reader :request

    # @return [String, nil] the `request-id` of the last response
    attr_reader :request_id

    # @return [Hash{Symbol, String=>Integer}] how many times the turn was resumed after each stop reason. The
    #   current stop reason always has a key.
    attr_reader :resumes_taken

    # @param message [Anthropic::Models::Beta::BetaMessage]
    # @param request [Anthropic::APIRequest]
    # @param request_id [String, nil]
    # @param resumes_taken [Hash{Symbol, String=>Integer}]
    def initialize(message:, request:, request_id:, resumes_taken:)
      @message = message
      @request = request
      @request_id = request_id
      @resumes_taken = resumes_taken
    end
  end

  # Finishes turns that stop early, so that one call returns the whole turn.
  #
  # When a response stops at `max_tokens`, the server timeout or `pause_turn`, the middleware resumes the turn: it sends
  # another request that continues where the response stopped. You get all the output as one response.
  #
  # It applies to `create` and `stream` on `client.beta.messages`, unless the request sets `thread`. To turn it off for
  # one call, pass `resumption: {type: :disabled}`.
  #
  # Other requests, such as `count_tokens` and batches, do not get the `resumption-2026-10-08` beta. If they need it,
  # pass it in `betas`.
  #
  # A thread from `client.beta.messages.thread` resumes its turns within the same limits. A tool runner stops at a turn
  # that reaches them.
  #
  # `max_tokens` and `timeout` apply to each request, not to the whole turn. `usage` is the total of the turn. If more
  # than one model served the turn, `usage` covers only the last one, and `usage.iterations` covers them all.
  #
  # A turn that cannot be resumed is returned as it is, with any block that was cut off in `incomplete_content`. If a
  # request that resumes the turn fails, the call raises its error.
  #
  # List this middleware first for other middleware to run on each request. A middleware after it that edits the body
  # has to make the same edit each time, or the API can reject the resume.
  #
  # This middleware cannot be combined with {BetaRefusalFallbackMiddleware}. To handle refusals, use the `fallbacks`
  # request param, where it is available. Fallbacks are not tried once a turn resumes. With auto-resume on, a fallback
  # model starts the text again instead of continuing it, so text before a `fallback` block can be repeated after it.
  # To avoid showing it twice, clear the reply's displayed text since the last tool result when that block arrives, and
  # send the history back unchanged. `stream.text` does not include the block, so read the stream's events instead.
  #
  # @example
  #   client = Anthropic::Client.new(middleware: [Anthropic::BetaAutoResumeMiddleware.new(max_resumes: 3)])
  class BetaAutoResumeMiddleware
    include Anthropic::Middleware

    # @param max_resumes [Integer, nil] the most times to resume one turn. Required unless you pass `should_resume`.
    # @param should_resume [#call, nil] decides from a {BetaAutoResumeContext} whether to resume a turn that stopped early.
    #   Return `true` to resume it, or `false` to get it as it is. Required unless you pass `max_resumes`.
    def initialize(max_resumes: nil, should_resume: nil)
      if max_resumes.nil? && should_resume.nil?
        raise ArgumentError.new("Expected at least one of `max_resumes` or `should_resume`")
      end

      @max_resumes = max_resumes
      @should_resume = should_resume
    end

    # @api private
    #
    # @param client [Anthropic::Client]
    # @param options [Hash{Symbol=>Object}, nil]
    # @return [Anthropic::BetaAutoResumeMiddleware, nil]
    def self.for_call(client, options) = [*client.middleware, *options.to_h[:middleware]].grep(self).last

    # @api private
    #
    # @param request [Anthropic::APIRequest]
    # @return [Turn]
    def start_turn(request) = Turn.new(request, max_resumes: @max_resumes, should_resume: @should_resume)

    # @param req [Anthropic::APIRequest]
    # @param nxt [#call]
    # @return [Anthropic::APIResponse]
    def call(req, nxt)
      return nxt.call(req) unless applies?(req)

      sent = with_resumption(req)
      return nxt.call(sent) unless sent.body in {resumption: {type: :enabled | "enabled"}}

      if Helpers::StainlessHelperHeader.helper?(sent.headers, Helpers::StainlessHelperHeader::FALLBACK_REFUSAL_MIDDLEWARE)
        raise Anthropic::Errors::Error.new(BetaRefusalFallbackMiddleware::RESUMPTION_ERROR)
      end
      return nxt.call(sent) if from_thread_helper?(req)

      instance = sent.metadata[:_auto_resume] = Object.new
      sent = sent.with(body: Helpers::Resumption.read_files(sent.body, sent.metadata[:_file_contents] ||= {}))
      first = nxt.call(sent)
      return first if first.status >= 300 || !sent.metadata[:_auto_resume].equal?(instance)

      turn = start_turn(req)
      resume = lambda do
        follow_up = sent.with(body: turn.next_body(sent.body))
        Anthropic::Internal::Transport::RetryControl.of(sent).send_with_retries(follow_up, nxt)
      end
      return respond_with_stream(req, turn, first, &resume) if req.streaming?

      respond_with_message(turn, first, &resume)
    end

    private

    # @return [Boolean]
    def applies?(req)
      req.body.is_a?(Hash) &&
        req.url.path.end_with?("/v1/messages") &&
        req.metadata.dig(:qualifiers, :beta) == "true" &&
        (req.body.values_at(:thread, "thread").none? || from_thread_helper?(req))
    end

    # @return [Boolean]
    def from_thread_helper?(req)
      Helpers::StainlessHelperHeader.helper?(req.headers, Helpers::StainlessHelperHeader::MESSAGE_THREAD)
    end

    # @return [Anthropic::APIRequest]
    def with_resumption(req)
      betas = [*req.headers["anthropic-beta"]&.split(/\s*,\s*/), Anthropic::Models::AnthropicBeta::RESUMPTION_2026_10_08.to_s]
      helpers = Helpers::StainlessHelperHeader.merged_value(
        req.headers,
        Helpers::StainlessHelperHeader::AUTO_RESUME_MIDDLEWARE
      )
      headers = {"anthropic-beta" => betas.uniq.join(","), Helpers::StainlessHelperHeader::HEADER => helpers}
      extra = req.body.slice("resumption", "container", "messages")
      body = Anthropic::Internal::Util.deep_merge(req.body.except(*extra.keys), JSON.parse(extra.to_json, symbolize_names: true))
      body[:resumption] = {type: :enabled} unless body.key?(:resumption) || continues_paused_turn?(body[:messages])
      req.with(headers: {**req.headers, **headers}, body:)
    end

    # With `resumption` enabled, the API only continues a paused turn from a token.
    def continues_paused_turn?(messages)
      return true if messages.to_a.empty?

      messages.last in {content: [*, {type: /_tool_(use|result)\z/}]}
    end

    # @return [Anthropic::APIResponse]
    def respond_with_message(turn, first)
      last = first.buffer!
      loop do
        message = JSON.parse(last.body.to_a.join, symbolize_names: true)
        turn.add(message, request_id: last.headers["request-id"])
        break unless turn.start_resume?

        last = yield.buffer!
      end
      return first unless turn.resumed?

      Anthropic::APIResponse.new(
        status: last.status,
        headers: last.headers.except("content-length"),
        body: turn.message.to_json,
        raw: last.raw,
        request: last.request
      )
    end

    # @return [Anthropic::APIResponse]
    def respond_with_stream(req, turn, first)
      req = req.with(url: first.request.url) if first.request
      events = turn.join_streams(typed_stream(req, first)) { typed_stream(req, yield) }
      first.wrap_body do
        Anthropic::Internal::Util.chain_fused(events) do |y|
          events.each { y << "event: #{_1.fetch(:event)}\ndata: #{_1.fetch(:data)}\n\n" }
        end
      end
    end

    # @return [Anthropic::Internal::Type::BaseStream]
    def typed_stream(req, res)
      req.stream.new(
        model: req.cast_to,
        url: req.url,
        status: res.status,
        headers: res.headers,
        response: res.raw,
        unwrap: req.unwrap,
        stream: Anthropic::Internal::Util.decode_content(res.headers, stream: res.body.each)
      )
    end

    class Turn
      # @return [Hash{Symbol=>Object}]
      attr_reader :message

      # @param request [Anthropic::APIRequest]
      # @param max_resumes [Integer, nil]
      # @param should_resume [#call, nil]
      def initialize(request, max_resumes:, should_resume:)
        @request = request
        @max_resumes = max_resumes
        @should_resume = should_resume
        @resumes_taken = {}
        @usage_by_model = {}
        @message = {content: [], usage: {iterations: []}}
      end

      # @return [Boolean]
      def resumed? = @resumes_taken.values.any?(&:positive?)

      # @param response [Hash{Symbol=>Object}]
      # @param request_id [String, nil]
      # @return [void]
      def add(response, request_id:)
        @request_id = request_id
        model = response[:model]
        usage = response[:usage].to_h
        iterations = name_models(usage[:iterations].to_a, model)
        iterations = [iteration(model, usage)] if iterations.empty?
        total = @usage_by_model[model] = add_counts(@usage_by_model[model].to_h, usage)
        @message = {
          **response,
          content: @message[:content] + response[:content].to_a,
          container: response[:container] || @message[:container],
          usage: {**total, iterations: @message[:usage][:iterations] + iterations}
        }
      end

      # @return [Boolean]
      def start_resume?
        return false unless @message.dig(:stop_details, :resumption, :type).to_s == "available"
        return false if @max_resumes && @resumes_taken.values.sum >= @max_resumes

        stop = Anthropic::Internal::Type::Converter.coerce(Anthropic::Models::Beta::BetaMessage, @message)
        @resumes_taken[stop.stop_reason] ||= 0
        context = BetaAutoResumeContext.new(
          message: stop,
          request: @request,
          request_id: @request_id,
          resumes_taken: @resumes_taken.dup
        )
        return false unless @should_resume.nil? || @should_resume.call(context)

        @resumes_taken[stop.stop_reason] += 1
        true
      rescue StandardError
        Anthropic::Internal::Transport::RetryControl.of(@request)&.stop_retries
        raise
      end

      # @param body [Hash{Symbol=>Object}]
      # @return [Hash{Symbol=>Object}]
      def next_body(body)
        resumption = {type: :enabled, token: @message.dig(:stop_details, :resumption, :token)}
        body = {**body, resumption:, messages: continued(body[:messages])}
        return body if @message[:container].nil?

        {**body, container: Helpers::Resumption.container(body[:container], @message[:container][:id])}
      end

      # @param stream [Anthropic::Internal::Type::BaseStream]
      # @return [Enumerable<Hash{Symbol=>String}>]
      def join_streams(stream)
        closed = false
        events = Enumerator.new do |y|
          forward = ->(event) { y << {event: event[:type].to_s, data: JSON.generate(event)} }

          part = StreamPart.new(stream, turn: self)
          part.each(&forward)
          while !closed && part.start_resume?
            part = StreamPart.new(stream = yield, turn: self, held: part.held)
            stream.close if closed
            part.each(&forward)
          end
          part.ending.each(&forward)
        end
        Anthropic::Internal::Util.fused_enum(events) do
          closed = true
          stream.close
        end
      end

      private

      def add_counts(total, usage)
        total.merge(usage) do |_, sum, count|
          case count
          in Hash then add_counts(sum.to_h, count)
          in Integer then sum.to_i + count
          in nil then sum
          else count
          end
        end
      end

      def name_models(iterations, model)
        named = iterations.reverse.map do |entry|
          type = entry[:type].to_s
          model = entry[:model] || model if %w[message fallback_message].include?(type)
          type == "message" ? {**entry, model:} : entry
        end
        named.reverse
      end

      def iteration(model, usage)
        fields = [:input_tokens, :output_tokens, :cache_read_input_tokens, :cache_creation_input_tokens]
        counts = fields.to_h { [_1, usage[_1].to_i] }
        {type: :message, model:, **counts, cache_creation: usage[:cache_creation]}
      end

      def continued(messages)
        return messages if @message[:content].empty?

        *earlier, last = messages
        unless last[:role].to_s == "assistant"
          return [*messages, {role: :assistant, content: @message[:content]}]
        end

        [*earlier, {**last, content: Helpers::Resumption.blocks(last[:content]) + @message[:content]}]
      end
    end

    # Holds back the `content_block_stop` of an incomplete block, because the next response may continue the block.
    class StreamPart < Anthropic::Helpers::Streaming::MessageStream
      # @return [Hash{Symbol=>Object}, nil]
      attr_reader :held

      # @param raw_stream [Anthropic::Internal::Type::BaseStream]
      # @param turn [Turn]
      # @param held [Hash{Symbol=>Object}, nil]
      def initialize(raw_stream, turn:, held: nil)
        @turn = turn
        @held = held
        @continues_block = !held.nil?
        @index_offset = turn.message[:content].length
        @tail = []
        super(raw_stream:)
      end

      # @return [void]
      def each
        return super unless block_given?

        forwarding = false
        super do |event|
          forwarding = true
          yield(event)
          forwarding = false
        end
      rescue Anthropic::Errors::APIConnectionError
        # A connection error from the caller must not send more events into its block.
        raise if forwarding
        return if complete?

        ending.each { yield(_1) }
        raise
      end

      # @return [Boolean]
      def start_resume?
        return false unless complete?

        message = dump(@accumated_message_snapshot)
        usage = {**message[:usage], **@tail[-2][:usage].compact}
        @turn.add({**message, usage:}, request_id:)
        @turn.start_resume?
      end

      # @return [Array<Hash{Symbol=>Object}>]
      def ending
        return @tail if @continues_block && !complete?
        return [@held, *@tail].compact unless complete? && @turn.resumed?

        *earlier, message_delta, message_stop = @tail
        container, usage = @turn.message.values_at(:container, :usage)
        message_delta = {**message_delta, delta: {**message_delta[:delta], container:}, usage:}
        [@held, *earlier, message_delta, message_stop].compact
      end

      private

      def complete? = @tail.last(2).map { _1[:type] } == [:message_delta, :message_stop]

      def dump(model) = Anthropic::Internal::Type::Converter.dump(model.class, model)

      def build_events(event:, message_snapshot:)
        data = dump(event)
        case event.type
        in :message_start
          @turn.resumed? ? events_of_whole_message(data[:message]) : [data]
        in :message_delta | :message_stop
          @tail << data
          []
        in :content_block_start
          start_block(data)
        in :content_block_delta
          add_to_unknown_block(message_snapshot.content[event.index], data[:delta])
          @held && data[:replayed] ? [] : [shifted(data)]
        in :content_block_stop
          stop_block(data)
        else
          [data]
        end
      end

      def events_of_whole_message(message)
        return [] if message[:stop_reason].nil?

        delta = message.slice(:stop_reason, :stop_sequence, :stop_details)
        @tail << {type: :message_delta, delta:, usage: message[:usage]}
        message[:content].each_with_index.flat_map do |content_block, index|
          start_block({type: :content_block_start, index:, content_block:}) +
            stop_block({type: :content_block_stop, index:, incomplete: false})
        end
      end

      def tracks_tool_input?(block) = super || (block.type.is_a?(String) && block.respond_to?(:input))

      def add_to_unknown_block(block, delta)
        return unless block.type.is_a?(String)

        fields = block.to_h
        case delta[:type]
        when :text_delta then fields[:text] = "#{fields[:text]}#{delta[:text]}"
        when :thinking_delta then fields[:thinking] = "#{fields[:thinking]}#{delta[:thinking]}"
        when :citations_delta then fields[:citations] = [*fields[:citations], delta[:citation]]
        when :signature_delta, :compaction_delta then fields.update(delta.except(:type))
        end
      end

      def start_block(event)
        return [] if @continues_block && event[:content_block][:type] != :fallback

        released = @held
        @held = nil
        [released, shifted(event)].compact
      end

      def stop_block(event)
        @continues_block = false
        @held = (shifted(event) if event[:incomplete])
        @held ? [] : [shifted(event)]
      end

      def shifted(event) = {**event, index: event[:index] + @index_offset}
    end

    private_constant :Turn, :StreamPart
  end
end
