# frozen_string_literal: true

module Anthropic
  module Helpers
    module AWS
      class Client < Anthropic::Client
        include Anthropic::Helpers::AWSAuth

        # @return [String, nil]
        attr_reader :aws_region

        # @return [String, nil]
        attr_reader :workspace_id

        # Creates and returns a new client for interacting with Anthropic models via the AWS gateway.
        #
        # AWS credentials are resolved in priority order:
        #   1. `api_key` constructor arg → API key mode (Authorization: Bearer header, no SigV4)
        #   2. `aws_access_key` + `aws_secret_access_key` args → SigV4 with explicit credentials
        #   3. `aws_profile` arg → SigV4 with named AWS profile
        #   4. `ANTHROPIC_AWS_API_KEY` env var → API key mode (only when no platform auth args given)
        #   5. Default AWS credential chain (env vars → shared config → instance profile) → SigV4
        #
        # When `skip_auth` is true, all auth is skipped and workspace_id is not required.
        #
        # `middleware` sees each attempt of a request before the client adds the workspace ID
        # header and signs it.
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
        # @param aws_region [String, nil] AWS region for the gateway URL and SigV4 signing.
        #   Defaults to `ENV["AWS_REGION"]`, then `ENV["AWS_DEFAULT_REGION"]`. Required in SigV4 mode.
        #
        # @param workspace_id [String, nil] Anthropic workspace ID, sent as `anthropic-workspace-id` header.
        #   Defaults to `ENV["ANTHROPIC_AWS_WORKSPACE_ID"]`
        #
        # @param skip_auth [Boolean] When true, skip all auth (no SigV4, no API key) and do not
        #   require workspace_id. Useful for testing or when auth is handled externally.
        #
        # @param base_url [String, nil] Override the default base URL for the API.
        #   Defaults to `ENV["ANTHROPIC_AWS_BASE_URL"]`, then `https://aws-external-anthropic.{region}.api.aws`.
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
          workspace_id: ENV["ANTHROPIC_AWS_WORKSPACE_ID"],
          skip_auth: false,
          base_url: ENV["ANTHROPIC_AWS_BASE_URL"],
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
            workspace_id: workspace_id,
            skip_auth: skip_auth,
            base_url: base_url,
            service_name: "aws-external-anthropic",
            env_api_key: "ANTHROPIC_AWS_API_KEY",
            env_workspace_id: "ANTHROPIC_AWS_WORKSPACE_ID",
            derive_base_url: ->(region) { "https://aws-external-anthropic.#{region}.api.aws" }
          )

          # In API-key mode the gateway key rides the base client's `api_key`
          # slot; {#resolve_default_credentials?} keeps first-party credential
          # auto-discovery out of the picture when it is absent. Every resource
          # the parent wires up stays available; {#build_request} rejects the
          # one route the gateway does not serve.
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
        end

        # @api private
        #
        # Fails fast on user profile action URLs, which the gateway does not serve.
        #
        # @param req [Hash{Symbol=>Object}]
        # @param opts [Hash{Symbol=>Object}]
        # @return [Hash{Symbol=>Object}]
        private def build_request(req, opts)
          # Id-parameterized routes pass `path` as an Array whose first element
          # is the format string (e.g. `["v1/user_profiles/%1$s/action_urls", id]`).
          if Array(req[:path]).first.to_s.match?(%r{\A(?:v1/user_profiles/[^/]+/action_urls)})
            raise NotImplementedError.new("User profile action URLs are not supported on the AWS gateway.")
          end

          super
        end

        # @api private
        #
        # @return [String]
        private def open_telemetry_scope = "#{super}.aws"

        # @api private
        #
        # @return [#call]
        private def provider_middleware = method(:aws_auth_provider)
      end
    end
  end
end
