# frozen_string_literal: true

module Anthropic
  # Specify HTTP behaviour to use for a specific request. These options supplement
  # or override those provided at the client level.
  #
  # When making a request, you can pass an actual {RequestOptions} instance, or
  # simply pass a Hash with symbol keys matching the attributes on this class.
  class RequestOptions < Anthropic::Internal::Type::BaseModel
    # @api private
    #
    # @param opts [Anthropic::RequestOptions, Hash{Symbol=>Object}]
    #
    # @raise [ArgumentError]
    def self.validate!(opts)
      case opts
      in Anthropic::RequestOptions | Hash
        opts.to_h.each_key do |k|
          unless fields.include?(k)
            raise ArgumentError.new("Request `opts` keys must be one of #{fields.keys}, got #{k.inspect}")
          end
        end
      else
        raise ArgumentError.new("Request `opts` must be a Hash or RequestOptions, got #{opts.inspect}")
      end
    end

    # @!attribute idempotency_key
    #   Deprecated: this option has no effect and will be removed in a future major version.
    #
    #   @return [String, nil]
    optional :idempotency_key, String

    # @!attribute extra_query
    #   Extra query params to send with the request. These are `.merge`’d into any
    #   `query` given at the client level.
    #
    #   @return [Hash{String=>Array<String>, String, nil}, nil]
    optional :extra_query, Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::ArrayOf[String]]

    # @!attribute extra_headers
    #   Extra headers to send with the request. These are `.merge`’d into any
    #   `extra_headers` given at the client level.
    #
    #   @return [Hash{String=>String, nil}, nil]
    optional :extra_headers, Anthropic::Internal::Type::HashOf[String, nil?: true]

    # @!attribute extra_body
    #   Extra data to send with the request. These are deep merged into any data
    #   generated as part of the normal request.
    #
    #   @return [Object, nil]
    optional :extra_body, Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::Unknown]

    # @!attribute open_telemetry
    #   OpenTelemetry settings for this request's span. Its one key is
    #   `:conversation_id`, the ID of the conversation that the request is part of.
    #
    #   @return [Hash{Symbol=>String}, nil]
    optional :open_telemetry, Anthropic::Internal::Type::HashOf[String]

    # @!attribute stream_idle_timeout
    #   The longest that a stream may go without receiving data, in seconds. `nil` means
    #   no limit.
    #
    #   @return [Float, nil]
    optional :stream_idle_timeout, Float

    # @!attribute middleware
    #   Middleware for this request: a `#call(req, nxt)` callable or an array of them.
    #   It runs inside the client's middleware. See {Anthropic::Middleware}.
    #
    #   @return [Array<#call>, #call, nil]
    optional :middleware, Anthropic::Internal::Type::Unknown

    # @!attribute max_retries
    #   Maximum number of retries to attempt after a failed initial request.
    #
    #   @return [Integer, nil]
    optional :max_retries, Integer

    # @!attribute timeout
    #   Request timeout in seconds. It limits a streaming call until the end of the
    #   stream.
    #
    #   @return [Float, nil]
    optional :timeout, Float

    # @!attribute fallback_state
    #   Shared {Anthropic::BetaFallbackState} for
    #   {Anthropic::BetaRefusalFallbackMiddleware}. Requests that pass the same
    #   instance start at the fallback the previous refusal pinned, so a
    #   conversation stays on the model that accepted.
    #
    #   @return [Anthropic::BetaFallbackState, nil]
    optional :fallback_state, Anthropic::Internal::Type::Unknown

    # @!method initialize(values = {})
    #   Returns a new instance of RequestOptions.
    #
    #   @param values [Hash{Symbol=>Object}]

    define_sorbet_constant!(:OrHash) do
      T.type_alias { T.any(Anthropic::RequestOptions, Anthropic::Internal::AnyHash) }
    end
  end
end
