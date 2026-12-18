# frozen_string_literal: true

module Anthropic
  module Helpers
    module Bedrock
      # Client for the Anthropic Bedrock Mantle API. Only the Messages API (/v1/messages)
      # and its subpaths are supported.
      #
      # Auth is resolved by the same precedence as the AWS gateway client, with
      # Mantle-specific environment variables that fall back to the AWS equivalents:
      #
      #   1. `api_key` constructor arg → API key mode (Authorization: Bearer header, no SigV4)
      #   2. `aws_access_key` + `aws_secret_access_key` args → SigV4 with explicit credentials
      #   3. `aws_profile` arg → SigV4 with named AWS profile
      #   4. `AWS_BEARER_TOKEN_BEDROCK` env (then `ANTHROPIC_AWS_API_KEY`) → API key mode
      #   5. Default AWS credential chain → SigV4
      class MantleClient < Anthropic::Client
        include Anthropic::Helpers::AWSAuth

        # @return [String, nil]
        attr_reader :aws_region

        # @return [Anthropic::Resources::Messages]
        attr_reader :messages

        # @return [Anthropic::Helpers::Bedrock::MantleClient::MantleBeta]
        attr_reader :beta

        # Creates and returns a new client for interacting with Anthropic models via Bedrock Mantle.
        # Only the Messages API (/v1/messages) is supported.
        #
        # `middleware` sees each attempt of a request before the client moves the user profile ID
        # into the body and signs it.
        #
        # @param api_key [String, nil] Anthropic API key (bypasses SigV4, uses Authorization: Bearer header)
        #
        # @param aws_access_key [String, nil] AWS access key ID for SigV4 signing
        #
        # @param aws_secret_access_key [String, nil] AWS secret access key for SigV4 signing
        #
        # @param aws_session_token [String, nil] Optional AWS session token for temporary credentials
        #
        # @param aws_profile [String, nil] AWS profile name (uses SigV4 with named profile)
        #
        # @param aws_region [String, nil] AWS region for the base URL and SigV4 signing.
        #   Defaults to `ENV["AWS_REGION"]`, then `ENV["AWS_DEFAULT_REGION"]`. Required in SigV4 mode.
        #
        # @param skip_auth [Boolean] When true, skip all auth.
        #
        # @param base_url [String, nil] Override the default base URL for the API.
        #   Defaults to `ENV["ANTHROPIC_BEDROCK_MANTLE_BASE_URL"]`, then
        #   `https://bedrock-mantle.{region}.api.aws/anthropic`.
        #
        # @param webhook_key [String, nil] Defaults to `ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"]`
        #
        # @param proxy [String, URI::Generic, nil] HTTP proxy URL, e.g., `"http://user:pass@proxy.example.com:8080"`. When `nil`,
        # `net/http` reads the `http_proxy`, `https_proxy`, and `no_proxy` environment
        # variables.
        #
        # @param max_retries [Integer] Max number of retries to attempt after a failed retryable request.
        #
        # @param timeout [Float, nil] Request timeout in seconds. Defaults to
        # `Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS` when `nil`. The default limits a
        # streaming call until the stream opens, and any other value until the end of the
        # stream.
        #
        # @param stream_idle_timeout [Float, nil] The longest that a stream may go without receiving data, in seconds. `nil` means
        # no limit.
        #
        # @param middleware [Array<#call>, #call, nil] Middleware that runs around each attempt of a request: a `#call(req, nxt)`
        # callable that returns an `Anthropic::APIResponse`, or an array of them,
        # outermost first. See {Anthropic::Middleware}.
        #
        # @param open_telemetry [Hash{Symbol=>Object}, Boolean, nil] OpenTelemetry tracing of this client's API calls. Each call emits a span when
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
        #   @option open_telemetry [#tracer] :tracer_provider Used in place of the registered tracer provider.
        #
        #   @option open_telemetry [Boolean] :propagation `false` sends no trace context headers, such as `traceparent`, with this
        #   client's requests, for an application whose HTTP client instrumentation already
        #   sends them, so that a request does not carry them twice. The spans are
        #   unaffected. Defaults to `true`.
        #
        #   @option open_telemetry [Hash{Symbol=>Object}, Boolean] :traces The settings of the spans. `true` and `false` are short for `{enabled: true}`
        #   and `{enabled: false}`. Its keys:
        #
        #   - `:enabled` (Boolean): `false` disables the spans, and the other keys are then
        #     unused. Defaults to `true`.
        #   - `:content_mode` (Symbol, String): `:content` adds the content of requests and
        #     responses to the spans, and `:metadata_only` does not. Defaults to
        #     `:metadata_only`.
        #   - `:max_content_bytes` (Integer): the most bytes of content that one span holds,
        #     1 or more. Content over the bound is cut, and the span then has
        #     `anthropic.content.truncated`. Defaults to 0.75 MB.
        #
        # @param initial_retry_delay [Float]
        #
        # @param max_retry_delay [Float]
        def initialize(
          api_key: nil,
          aws_access_key: nil,
          aws_secret_access_key: nil,
          aws_session_token: nil,
          aws_profile: nil,
          aws_region: ENV["AWS_REGION"] || ENV["AWS_DEFAULT_REGION"],
          skip_auth: false,
          base_url: ENV["ANTHROPIC_BEDROCK_MANTLE_BASE_URL"],
          webhook_key: ENV["ANTHROPIC_WEBHOOK_SIGNING_KEY"],
          proxy: nil,
          max_retries: self.class::DEFAULT_MAX_RETRIES,
          timeout: nil,
          stream_idle_timeout: self.class::DEFAULT_STREAM_IDLE_TIMEOUT_IN_SECONDS,
          middleware: nil,
          open_telemetry: nil,
          initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
          max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY
        )
          effective_api_key, resolved_base_url = setup_aws_auth(
            api_key: api_key,
            aws_access_key: aws_access_key,
            aws_secret_access_key: aws_secret_access_key,
            aws_session_token: aws_session_token,
            aws_profile: aws_profile,
            aws_region: aws_region,
            skip_auth: skip_auth,
            base_url: base_url,
            service_name: "bedrock-mantle",
            env_api_key: "AWS_BEARER_TOKEN_BEDROCK",
            env_api_key_fallback: "ANTHROPIC_AWS_API_KEY",
            derive_base_url: ->(region) { "https://bedrock-mantle.#{region}.api.aws/anthropic" }
          )

          super(
            api_key: effective_api_key,
            auth_token: nil,
            base_url: resolved_base_url,
            webhook_key: webhook_key,
            proxy: proxy,
            max_retries: max_retries,
            timeout: timeout,
            stream_idle_timeout: stream_idle_timeout,
            middleware: middleware,
            open_telemetry: open_telemetry,
            initial_retry_delay: initial_retry_delay,
            max_retry_delay: max_retry_delay
          )

          # Only initialize supported resources
          @messages = Anthropic::Resources::Messages.new(client: self)
          @beta = MantleBeta.new(client: self)
        end

        # Models listing is not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported.
        def models
          raise NotImplementedError,
                "Models listing is not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
        end

        # @api private
        #
        # @return [Boolean]
        def message_threads? = false

        # Files are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported.
        def files
          raise NotImplementedError,
                "Files are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
        end

        # Skills are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported.
        def skills
          raise NotImplementedError,
                "Skills are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
        end

        # User profiles are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported.
        def user_profiles
          raise NotImplementedError,
                "User profiles are not supported on Bedrock Mantle. " \
                "Only Messages (/v1/messages) is supported."
        end

        # Organization management is not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported.
        def organization
          raise NotImplementedError,
                "Organization management is not supported on Bedrock Mantle. " \
                "Only Messages (/v1/messages) is supported."
        end

        # @api private
        #
        # @return [Hash{String=>String}]
        def open_telemetry_attributes
          {**super, Anthropic::Internal::Tracing::GEN_AI_PROVIDER_NAME => "aws.bedrock"}
        end

        # @api private
        #
        # @return [String]
        private def open_telemetry_scope = "#{super}.bedrock"

        # @api private
        #
        # @return [#call]
        private def provider_middleware
          ->(req, nxt) { aws_auth_provider(adapt_request(req), nxt) }
        end

        # @api private
        #
        # Mantle drops custom request headers, so Messages and token counting send the user profile ID
        # in the body.
        #
        # @param req [Anthropic::APIRequest]
        # @return [Anthropic::APIRequest]
        private def adapt_request(req)
          path = req.url.path.to_s
          return req unless req.method == :post && path.end_with?("/v1/messages", "/v1/messages/count_tokens")

          body = req.body
          profile_headers, headers = req.headers.partition do |name, _|
            name.to_s.casecmp?("anthropic-user-profile-id")
          end
          user_profile_id = profile_headers.last&.last
          return req if user_profile_id.to_s.empty? || !body.is_a?(Hash)

          unless body.keys.any? { _1.to_s == "user_profile_id" }
            body = {**body, user_profile_id: user_profile_id}
          end
          req.with(headers: headers.to_h, body: body)
        end

        # Restricted Beta service that only exposes messages. Other beta resources
        # (models, files, skills, user profiles) are not supported on Bedrock Mantle.
        class MantleBeta
          # @return [Anthropic::Resources::Beta::Messages]
          attr_reader :messages

          # @api private
          def initialize(client:)
            @messages = Anthropic::Resources::Beta::Messages.new(client: client)
          end

          def models
            raise NotImplementedError,
                  "Beta models are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
          end

          def files
            raise NotImplementedError,
                  "Beta files are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
          end

          def skills
            raise NotImplementedError,
                  "Beta skills are not supported on Bedrock Mantle. Only Messages (/v1/messages) is supported."
          end

          def user_profiles
            raise NotImplementedError,
                  "Beta user profiles are not supported on Bedrock Mantle. " \
                  "Only Messages (/v1/messages) is supported."
          end
        end
      end
    end
  end
end
