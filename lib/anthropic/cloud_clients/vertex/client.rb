# frozen_string_literal: true

module Anthropic
  module Helpers
    module Vertex
      class Client < Anthropic::Client
        # @return [String]
        attr_reader :region

        # @return [String]
        attr_reader :project_id

        # @return [Anthropic::Resources::Messages]
        attr_reader :messages

        # @return [Anthropic::Resources::Beta]
        attr_reader :beta

        # Creates and returns a new client for interacting with the GCP Vertex API for Anthropic models.
        #
        # GCP credentials are resolved according to Application Default Credentials, described at
        #   https://cloud.google.com/docs/authentication/provide-credentials-adc
        #
        # `middleware` sees each attempt of a request before the client rewrites it for Vertex
        # and adds the Google token.
        #
        # @param region [String, nil] Enforce the GCP Region to use. If unset, the region may be set with the CLOUD_ML_REGION environment variable.
        #
        # @param project_id [String, nil] Enforce the GCP Project ID to use. If unset, the project_id may be set with the ANTHROPIC_VERTEX_PROJECT_ID environment variable.
        #
        # @param base_url [String, nil] Override the default base URL for the API, e.g., `"https://api.example.com/v2/"`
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
          region: ENV["CLOUD_ML_REGION"],
          project_id: ENV["ANTHROPIC_VERTEX_PROJECT_ID"],
          base_url: nil,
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
          begin
            require("googleauth")
          rescue LoadError
            message = <<~MSG

              In order to access Anthropic models on Vertex you must require the `googleauth` gem.
              You can install it by adding the following to your Gemfile:

                  gem "googleauth"

              and then running `bundle install`.

              Alternatively, if you are not using Bundler, simply run:

                  gem install googleauth
            MSG

            raise RuntimeError.new(message)
          end

          if region.to_s.empty?
            # rubocop:disable Layout/LineLength
            message = "No region was given. The client should be instantiated with the `region` argument or the `CLOUD_ML_REGION` environment variable should be set."
            # rubocop:enable Layout/LineLength
            raise ArgumentError.new(message)
          end
          @region = region

          if project_id.to_s.empty?
            # rubocop:disable Layout/LineLength
            message = "No project_id was given and it could not be resolved from credentials. The client should be instantiated with the `project_id` argument or the `ANTHROPIC_VERTEX_PROJECT_ID` environment variable should be set."
            # rubocop:enable Layout/LineLength
            raise ArgumentError.new(message)
          end
          @project_id = project_id
          @authorization = nil

          base_url = ENV["ANTHROPIC_VERTEX_BASE_URL"] if base_url.to_s.empty?
          if base_url.to_s.empty?
            base_url =
              case @region.to_s
              when "global"
                "https://aiplatform.googleapis.com/v1"
              when "us", "eu"
                "https://aiplatform.#{@region}.rep.googleapis.com/v1"
              else
                "https://#{@region}-aiplatform.googleapis.com/v1"
              end
          end

          super(
            api_key: nil,
            auth_token: nil,
            base_url: base_url,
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

          @messages = Anthropic::Resources::Messages.new(client: self)
          @beta = Anthropic::Resources::Beta.new(client: self)
        end

        # @api private
        #
        # Auth is Google OAuth (or a per-request token) only — never resolve
        # ambient first-party credentials, which would fold the shared config
        # store's headers and bearer into requests bound for a third-party
        # endpoint.
        #
        # @return [Boolean]
        private def resolve_default_credentials? = false

        # @api private
        #
        # @return [Boolean]
        def message_threads? = false

        def files
          raise NotImplementedError, "Files are not supported on Vertex."
        end

        def skills
          raise NotImplementedError, "Skills are not supported on Vertex."
        end

        def user_profiles
          raise NotImplementedError, "Managing user profiles is not supported on Vertex."
        end

        # @api private
        #
        # @param req [Hash{Symbol=>Object}] .
        #
        #   @option req [Symbol] :method
        #
        #   @option req [String, Array<String>] :path
        #
        #   @option req [Hash{String=>Array<String>, String, nil}, nil] :query
        #
        #   @option req [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}, nil] :headers
        #
        #   @option req [Object, nil] :body
        #
        #   @option req [Symbol, Integer, Array<Symbol, Integer>, Proc, nil] :unwrap
        #
        #   @option req [Class<Anthropic::Internal::Type::BasePage>, nil] :page
        #
        #   @option req [Class<Anthropic::Internal::Type::BaseStream>, nil] :stream
        #
        #   @option req [Anthropic::Internal::Type::Converter, Class, nil] :model
        #
        # @param opts [Hash{Symbol=>Object}] .
        #
        #   @option opts [String, nil] :idempotency_key
        #
        #   @option opts [Hash{String=>Array<String>, String, nil}, nil] :extra_query
        #
        #   @option opts [Hash{String=>String, nil}, nil] :extra_headers
        #
        #   @option opts [Object, nil] :extra_body
        #
        #   @option opts [Integer, nil] :max_retries
        #
        #   @option opts [Float, nil] :timeout
        #
        # @return [Hash{Symbol=>Object}]
        private def build_request(req, opts)
          # Only a request of an SDK method has a route. Any other is sent whatever its path.
          route = req[:span_route].to_s
          if route.start_with?("/v1/messages/batches")
            raise NotImplementedError.new("The Batch API is not supported in the Vertex client yet")
          end
          if route.start_with?("/v1/user_profiles")
            raise NotImplementedError.new("Managing user profiles is not supported on Vertex.")
          end
          if route.start_with?("/v1/organizations")
            raise NotImplementedError.new("Managing an organization is not supported on Vertex.")
          end

          super
        end

        # @api private
        #
        # @return [Hash{String=>String}]
        def open_telemetry_attributes
          {**super, Anthropic::Internal::Tracing::GEN_AI_PROVIDER_NAME => "gcp.vertex_ai"}
        end

        # @api private
        #
        # @return [String]
        private def open_telemetry_scope = "#{super}.vertex"

        # @api private
        #
        # The Vertex provider middleware: rewrites the canonical request into
        # Vertex's shape and applies the Google OAuth `authorization` header.
        # Appended innermost on every dispatch (below user middleware) and runs
        # per attempt, so a middleware that re-issues the request gets a fresh
        # token per leg, mirroring the Bedrock SigV4 placement.
        #
        # @return [#call]
        private def provider_middleware
          lambda do |req, nxt|
            nxt.call(apply_google_auth(adapt_request(req)))
          end
        end

        # @api private
        #
        # @param req [Anthropic::APIRequest]
        # @return [Anthropic::APIRequest]
        private def apply_google_auth(req)
          return req if req.headers.key?("authorization")
          # `follow_redirect` stripped `authorization` for a cross-origin hop —
          # don't re-add it and leak the bearer token to the new origin.
          return req if req.metadata[:cross_origin_redirect]

          # Memoized: the credentials object caches its token and self-refreshes
          # on expiry, so each retry leg still gets a fresh-enough token without
          # re-resolving ADC (a blocking metadata-server/token-endpoint
          # round-trip) on every attempt.
          authorization =
            @authorization ||= Google::Auth.get_application_default(["https://www.googleapis.com/auth/cloud-platform"])
          # `req.headers` may be the deep-frozen hash a middleware saw, and
          # googleauth's `#apply` does `clone` (which preserves frozen) then
          # `[]=` — so it must be handed a fresh, mutable copy.
          Anthropic::Credentials::ConnectionErrors.wrap(req.url) do
            req.with(headers: authorization.apply({**req.headers}))
          end
        end

        # @api private
        #
        # Rewrites the canonical Anthropic request into Vertex's shape — moves
        # the `anthropic-version` header into the body, drops `:model` from the
        # body (keeping `:stream`) and retargets the URL to
        # `projects/{project}/locations/{region}/publishers/anthropic/models/{model}:{rawPredict|streamRawPredict}`.
        # Called from {#provider_middleware}, so user middleware sees the
        # canonical request. Pure: the incoming request, its body, headers,
        # and URI are never mutated (they are reused across retry attempts).
        #
        # @param req [Anthropic::APIRequest]
        # @return [Anthropic::APIRequest]
        private def adapt_request(req)
          body = req.body
          headers = req.headers
          url = req.url
          path = url.path.to_s
          query_ok = url.query.nil? || url.query == "beta=true"

          publisher_path = ->(resource) do
            Anthropic::Internal::Util.interpolate_path(
              ["projects/%1$s/locations/%2$s/publishers/anthropic/%3$s", @project_id, region, resource]
            )
          end

          version = headers["anthropic-version"]
          headers = headers.except("anthropic-version") if version

          if body.is_a?(Hash)
            body = body.dup
            body[:anthropic_version] ||= version if version

            if (anthropic_beta = body.delete(:"anthropic-beta"))
              headers = headers.merge("anthropic-beta" => Array(anthropic_beta).join(","))
            end
          end

          if req.method == :post && query_ok && path.end_with?("/v1/messages")
            unless body.is_a?(Hash)
              raise ArgumentError.new("Expected json data to be a hash for post /v1/messages")
            end

            model = Anthropic::Internal::Util.encode_path(body.delete(:model).to_s)
            specifier = body[:stream] ? "streamRawPredict" : "rawPredict"
            predict_path = ->(name) { "#{publisher_path.call('models')}/#{name}:#{specifier}" }
            # With its `:specifier` a model of `..` is not a dot segment. Some servers and proxies
            # drop a segment's `;` parameters, though, and here the specifier goes with them.
            problem =
              if model.empty? || model.start_with?(";")
                "an empty path parameter"
              elsif model.start_with?(".;", "..;")
                "the dot segment #{model.inspect}"
              end
            if problem
              raise ArgumentError.new(
                "The request was not sent: path #{predict_path.call(model).inspect} has #{problem}, " \
                "which would send it to a different URL"
              )
            end

            # A server that drops `;` and the rest of a segment would drop the specifier too.
            url = rewrite_path(url, %r{v1/messages\z}, predict_path.call(model.gsub(";", "%3B")))
          elsif req.method == :post && query_ok && path.end_with?("/v1/messages/count_tokens")
            count_tokens_path = "#{publisher_path.call('models')}/count-tokens:rawPredict"
            url = rewrite_path(url, %r{v1/messages/count_tokens\z}, count_tokens_path)
          elsif path.include?("/v1/v1/")
            # The base URL ends with the `/v1` that the path of an API request starts with.
            url = url.dup
            url.path = path.sub("/v1/v1/", "/v1/")
          end

          return req if body.equal?(req.body) && headers.equal?(req.headers) && url.equal?(req.url)
          req.with(body: body, headers: headers, url: url)
        end

        # @api private
        #
        # Retarget `url`'s path (replacing `pattern` with `replacement`) and drop
        # its query, returning a fresh copy so the incoming request's URI is left
        # untouched.
        #
        # @param url [URI::Generic]
        # @param pattern [Regexp]
        # @param replacement [String]
        # @return [URI::Generic]
        private def rewrite_path(url, pattern, replacement)
          url = url.dup
          url.path = url.path.to_s.sub(pattern, replacement)
          url.query = nil
          url
        end
      end
    end
  end
end
