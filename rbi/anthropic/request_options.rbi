# typed: strong

module Anthropic
  # Specify HTTP behaviour to use for a specific request. These options supplement
  # or override those provided at the client level.
  #
  # When making a request, you can pass an actual {RequestOptions} instance, or
  # simply pass a Hash with symbol keys matching the attributes on this class.
  class RequestOptions < Anthropic::Internal::Type::BaseModel
    OrHash =
      T.type_alias do
        T.any(Anthropic::RequestOptions, Anthropic::Internal::AnyHash)
      end

    # @api private
    sig { params(opts: Anthropic::RequestOptions::OrHash).void }
    def self.validate!(opts)
    end

    # Deprecated: this option has no effect and will be removed in a future major version.
    sig { returns(T.nilable(String)) }
    attr_accessor :idempotency_key

    # Extra query params to send with the request. These are `.merge`’d into any
    # `query` given at the client level.
    sig do
      returns(
        T.nilable(T::Hash[String, T.nilable(T.any(T::Array[String], String))])
      )
    end
    attr_accessor :extra_query

    # Extra headers to send with the request. These are `.merge`’d into any
    # `extra_headers` given at the client level.
    sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
    attr_accessor :extra_headers

    # Extra data to send with the request. These are deep merged into any data
    # generated as part of the normal request.
    sig { returns(T.nilable(T.anything)) }
    attr_accessor :extra_body

    # OpenTelemetry settings for this request's span. Its one key is
    # `:conversation_id`, the ID of the conversation that the request is part of.
    sig { returns(T.nilable({ conversation_id: T.nilable(String) })) }
    attr_accessor :open_telemetry

    # The longest that a stream may go without receiving data, in seconds. `nil` means
    # no limit.
    sig { returns(T.nilable(Float)) }
    attr_accessor :stream_idle_timeout

    # Middleware for this request: a `#call(req, nxt)` callable or an array of them.
    # It runs inside the client's middleware. See {Anthropic::Middleware}.
    sig { returns(T.nilable(Anthropic::Middleware::EntryOrArray)) }
    attr_accessor :middleware

    # Maximum number of retries to attempt after a failed initial request.
    sig { returns(T.nilable(Integer)) }
    attr_accessor :max_retries

    # Request timeout in seconds. It limits a streaming call until the end of the
    # stream.
    sig { returns(T.nilable(Float)) }
    attr_accessor :timeout

    # Shared {Anthropic::BetaFallbackState} for
    # {Anthropic::BetaRefusalFallbackMiddleware}. Requests that pass the same
    # instance start at the fallback the previous refusal pinned.
    sig { returns(T.nilable(Anthropic::BetaFallbackState)) }
    attr_accessor :fallback_state

    # Returns a new instance of RequestOptions.
    sig do
      params(values: Anthropic::Internal::AnyHash).returns(T.attached_class)
    end
    def self.new(values = {})
    end
  end
end
