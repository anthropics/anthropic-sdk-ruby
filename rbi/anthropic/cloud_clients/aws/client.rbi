# typed: strong

module Anthropic
  module Helpers
    module AWS
      class Client < Anthropic::Client
        sig { returns(T.nilable(String)) }
        attr_reader :aws_region

        sig { returns(T.nilable(String)) }
        attr_reader :workspace_id

        # Creates and returns a new client for interacting with Anthropic models via the AWS
        # gateway.
        #
        # `middleware` sees each attempt of a request before the client adds the workspace ID
        # header and signs it.
        sig do
          params(
            api_key: T.nilable(String),
            aws_access_key: T.nilable(String),
            aws_secret_access_key: T.nilable(String),
            aws_session_token: T.nilable(String),
            aws_profile: T.nilable(String),
            aws_region: T.nilable(String),
            workspace_id: T.nilable(String),
            skip_auth: T::Boolean,
            base_url: T.nilable(String),
            webhook_key: T.nilable(String),
            proxy: T.nilable(T.any(String, URI::Generic)),
            max_retries: Integer,
            timeout: T.nilable(Float),
            stream_idle_timeout: T.nilable(Float),
            middleware: T.nilable(Anthropic::Middleware::EntryOrArray),
            open_telemetry:
              T.nilable(T.any(T::Boolean, Anthropic::Internal::AnyHash)),
            initial_retry_delay: Float,
            max_retry_delay: Float
          ).returns(T.attached_class)
        end
        def self.new(
          api_key: nil,
          aws_access_key: nil,
          aws_secret_access_key: nil,
          aws_session_token: nil,
          aws_profile: nil,
          aws_region: nil,
          workspace_id: nil,
          skip_auth: false,
          base_url: nil,
          # Defaults to `ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"]`
          webhook_key: ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"],
          # HTTP proxy URL, e.g., `"http://user:pass@proxy.example.com:8080"`. When `nil`,
          # `net/http` reads the `http_proxy`, `https_proxy`, and `no_proxy` environment
          # variables.
          proxy: nil,
          # Max number of retries to attempt after a failed retryable request.
          max_retries: Anthropic::Client::DEFAULT_MAX_RETRIES,
          # Request timeout in seconds. Defaults to
          # `Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS` when `nil`. The default limits a
          # streaming call until the stream opens, and any other value until the end of the
          # stream.
          timeout: nil,
          # The longest that a stream may go without receiving data, in seconds. `nil` means
          # no limit.
          stream_idle_timeout: Anthropic::Client::DEFAULT_STREAM_IDLE_TIMEOUT_IN_SECONDS,
          # Middleware that runs around each attempt of a request: a `#call(req, nxt)`
          # callable that returns an `Anthropic::APIResponse`, or an array of them,
          # outermost first. See {Anthropic::Middleware}.
          middleware: nil,
          # OpenTelemetry tracing of this client's API calls. Each call emits a span when
          # the application has registered a tracer provider with the OpenTelemetry API.
          # `true` and `false` are short for `{traces: true}` and `{traces: false}`. Keys
          # can be Strings, and an unknown key raises `ArgumentError`. A client that is
          # given no option reads `ENV["ANTHROPIC_OPEN_TELEMETRY"]`, where `false` is
          # `open_telemetry: false`, `ENV["ANTHROPIC_OPEN_TELEMETRY_PROPAGATION"]`, where
          # `false` is `propagation: false`,
          # `ENV["ANTHROPIC_OPEN_TELEMETRY_TRACES_CONTENT_MODE"]` and
          # `ENV["ANTHROPIC_OPEN_TELEMETRY_TRACES_MAX_CONTENT_BYTES"]`. A client that is
          # given the option, even `true` or `{}`, reads none of them.
          #
          # - `:tracer_provider` is used in place of the registered tracer provider.
          # - `propagation: false` sends no trace context headers, such as `traceparent`,
          #   with this client's requests, for an application whose HTTP client
          #   instrumentation already sends them, so that a request does not carry them
          #   twice. The spans are unaffected. Defaults to `true`.
          # - `:traces` holds the settings of the spans. `true` and `false` are short for
          #   `{enabled: true}` and `{enabled: false}`. Its keys:
          #   - `enabled: false` disables the spans, and the other keys are then unused.
          #     Defaults to `true`.
          #   - `content_mode: :content` adds the content of requests and responses to the
          #     spans, and `:metadata_only` does not. Defaults to `:metadata_only`.
          #   - `:max_content_bytes` is the most bytes of content that one span holds, an
          #     Integer of 1 or more. Content over the bound is cut, and the span then has
          #     `anthropic.content.truncated`. Defaults to 0.75 MB.
          open_telemetry: nil,
          initial_retry_delay: Anthropic::Client::DEFAULT_INITIAL_RETRY_DELAY,
          max_retry_delay: Anthropic::Client::DEFAULT_MAX_RETRY_DELAY
        )
        end

        # @api private
        sig do
          override
            .params(
              req:
                Anthropic::Internal::Transport::BaseClient::RequestComponents,
              opts: Anthropic::Internal::AnyHash
            )
            .returns(Anthropic::Internal::Transport::BaseClient::RequestInput)
        end
        private def build_request(req, opts)
        end

        # @api private
        sig { override.returns(Anthropic::Middleware::Entry) }
        private def provider_middleware
        end

        sig do
          params(
            aws_access_key: T.nilable(String),
            aws_secret_access_key: T.nilable(String),
            aws_session_token: T.nilable(String),
            aws_profile: T.nilable(String)
          ).returns(T.untyped)
        end
        private def resolve_credentials(
          aws_access_key:,
          aws_secret_access_key:,
          aws_session_token:,
          aws_profile:
        )
        end
      end
    end
  end
end
