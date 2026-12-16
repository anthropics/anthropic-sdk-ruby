# frozen_string_literal: true

module Anthropic
  module Helpers
    module Bedrock
      class Client < Anthropic::Client
        include Anthropic::Helpers::AWSAuth

        # @return [Anthropic::Resources::Messages]
        attr_reader :messages

        # @return [Anthropic::Helpers::Bedrock::Client::Beta]
        attr_reader :beta

        # @return [String]
        attr_reader :aws_region

        # @return [Aws::Credentials, nil]
        def aws_credentials = @signer&.credentials_provider&.credentials

        # @return [String, nil]
        def api_key = @auth_token

        # Creates and returns a new client for interacting with the AWS Bedrock API for Anthropic models.
        #
        # AWS credentials are resolved according to the AWS SDK's default resolution order, described at
        #   https://docs.aws.amazon.com/sdk-for-ruby/v3/developer-guide/setup-config.html#credchain or https://github.com/aws/aws-sdk-ruby?tab=readme-ov-file#configuration
        #
        # @param aws_region [String, nil] Enforce the AWS Region to use. If unset, the region is set according to the
        #   AWS SDK's default resolution order, described at https://github.com/aws/aws-sdk-ruby?tab=readme-ov-file#configuration
        #   With an API key, defaults to `ENV["AWS_REGION"]`, then `ENV["AWS_DEFAULT_REGION"]`.
        #
        # @param aws_access_key [String, nil]  Optional AWS access key to use for authentication. Overrides profile and credential provider chain
        #
        # @param aws_secret_key [String, nil] Optional AWS secret access key to use for authentication. Overrides profile and credential provider chain
        #
        # @param aws_session_token [String, nil] Optional AWS session token to use for authentication. Overrides profile and credential provider chain
        #
        # @param aws_profile [String, nil] Optional AWS profile to use for authentication. Overrides the credential provider chain
        #
        # @param api_key [String, nil] Optional API key for Bearer token authentication. Mutually exclusive with AWS
        #   credentials. Falls back to the `AWS_BEARER_TOKEN_BEDROCK` environment variable if not provided.
        #
        # @param base_url [String, nil] Override the default base URL for the API, e.g., `"https://api.example.com/v2/"`.
        #   Every request goes to it, including those that otherwise go to `https://bedrock.{aws_region}.amazonaws.com/anthropic`.
        #
        # @param max_retries [Integer] The maximum number of times to retry a request if it fails
        #
        # @param timeout [Float, nil] Request timeout in seconds. Defaults to
        #   `Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS` when `nil`.
        #
        # @param initial_retry_delay [Float] The number of seconds to wait before retrying a request
        #
        # @param max_retry_delay [Float] The maximum number of seconds to wait before retrying a request
        #
        # @param middleware [Array<#call>, #call, nil] Per-attempt HTTP around-middleware. See
        #   {Anthropic::Middleware}. Middleware sees the canonical Anthropic request shape;
        #   the Bedrock URL rewrite and SigV4 signing happen inside the continuation, per
        #   attempt.
        #
        # @param open_telemetry [Hash{Symbol=>Object}, Boolean, nil] OpenTelemetry tracing of this
        #   client's API calls. See {Anthropic::Client#initialize}.
        #
        def initialize(
          aws_region: nil,
          base_url: nil,
          max_retries: self.class::DEFAULT_MAX_RETRIES,
          timeout: nil,
          initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
          max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY,
          aws_access_key: nil,
          aws_secret_key: nil,
          aws_session_token: nil,
          aws_profile: nil,
          api_key: nil,
          middleware: nil,
          open_telemetry: nil
        )
          api_key ||= ENV["AWS_BEARER_TOKEN_BEDROCK"]

          has_aws_credentials = !aws_access_key.nil? || !aws_secret_key.nil? || !aws_session_token.nil? || !aws_profile.nil?
          if !api_key.nil? && has_aws_credentials
            raise ArgumentError.new(
              "Cannot specify both `api_key` and AWS credentials (`aws_access_key`, `aws_secret_key`, `aws_session_token`, `aws_profile`)"
            )
          end

          if api_key.nil?
            begin
              require("aws-sdk-bedrockruntime")
            rescue LoadError
              message = <<~MSG

                In order to access Anthropic models on Bedrock you must require the `aws-sdk-bedrockruntime` gem.
                You can install it by adding the following to your Gemfile:

                    gem "aws-sdk-bedrockruntime"

                and then running `bundle install`.

                Alternatively, if you are not using Bundler, simply run:

                    gem install aws-sdk-bedrockruntime
              MSG

              raise RuntimeError.new(message)
            end

            @aws_region, credentials_provider = resolve_region_and_credentials(
              aws_region: aws_region,
              aws_secret_key: aws_secret_key,
              aws_access_key: aws_access_key,
              aws_session_token: aws_session_token,
              aws_profile: aws_profile
            )

            @signer = Aws::Sigv4::Signer.new(
              service: "bedrock",
              region: @aws_region,
              credentials_provider: credentials_provider
            )
          else
            @aws_region = aws_region || env_lookup("AWS_REGION", "AWS_DEFAULT_REGION")
          end

          base_url = ENV["ANTHROPIC_BEDROCK_BASE_URL"] if base_url.to_s.empty?
          @base_url_derived = base_url.to_s.empty?
          base_url = "https://bedrock-runtime.#{@aws_region}.amazonaws.com" if @base_url_derived

          # For AWSAuth#auth_headers: suppress key headers in SigV4 mode; in
          # API-key mode fall through to the base bearer-token handling.
          @use_sig_v4 = !@signer.nil?

          # The Bedrock bearer rides the base client's `auth_token` slot;
          # {#resolve_default_credentials?} keeps first-party credential
          # auto-discovery out of the picture when it is absent.
          super(
            api_key: nil,
            auth_token: @signer ? nil : api_key,
            base_url: base_url,
            timeout: timeout,
            max_retries: max_retries,
            initial_retry_delay: initial_retry_delay,
            max_retry_delay: max_retry_delay,
            middleware: middleware,
            open_telemetry: open_telemetry
          )

          @beta = Beta.new(client: self)
        end

        # The Models API is not available on Bedrock, so the resource the
        # parent wires up would target routes the Bedrock host does not serve
        # — keep it unavailable, matching the SDK's other Bedrock clients.
        #
        # @raise [NotImplementedError]
        def models
          # rubocop:disable Layout/LineLength
          message = "Please instead use https://docs.anthropic.com/en/api/claude-on-amazon-bedrock#list-available-models to list available models on Bedrock."
          # rubocop:enable Layout/LineLength
          raise NotImplementedError.new(message)
        end

        # @api private
        #
        # @return [Boolean]
        def message_threads? = false

        def files
          raise NotImplementedError, "Files are not supported on Bedrock."
        end

        def skills
          raise NotImplementedError, "Skills are not supported on Bedrock."
        end

        def user_profiles
          raise NotImplementedError, "User profiles are not supported on Bedrock."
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
          validate_bedrock_request!(req)
          return super unless req[:qualifiers]&.key?(:bedrock)

          path = Anthropic::Internal::Util.interpolate_path(req.fetch(:path))
          path = "https://bedrock.#{@aws_region}.amazonaws.com/anthropic/#{path}" if @base_url_derived
          super({**req, path: path}, opts).tap { _1.fetch(:metadata)[:control_plane] = true }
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
        # The Bedrock provider middleware: rewrites the canonical request into
        # Bedrock's shape and SigV4-signs it. Appended innermost on every
        # dispatch (below user middleware) and runs per attempt, so each retry
        # or middleware-re-issued leg is re-adapted and re-signed for its own
        # model and URL.
        #
        # @return [#call]
        private def provider_middleware
          lambda do |req, nxt|
            unless req.metadata[:control_plane]
              # In `metadata` because that also reaches the request that follows a redirect.
              req.metadata[:bedrock_count_tokens] = true if count_tokens_request?(req)
              req = adapt_request(req)
            end
            # `follow_redirect` stripped `authorization` for a cross-origin
            # hop — don't re-sign and leak credentials to the new origin.
            req = sign_aws_request(req) if @signer && !req.metadata[:cross_origin_redirect]
            res = nxt.call(req)
            # `invoke-with-response-stream` returns AWS event-stream framing,
            # not SSE — transcode so `Util.decode_sse` and the streaming
            # helpers work unchanged.
            res = adapt_stream_response(res) if EventStream::AWS_CONTENT_TYPE.match?(res.headers["content-type"].to_s)
            res = adapt_count_tokens_response(res) if req.metadata[:bedrock_count_tokens] && res.status < 300
            res
          end
        end

        # @api private
        #
        # Rebuilds the response with the body transcoded from AWS event-stream
        # framing to SSE bytes and the `content-type` rewritten so
        # {Anthropic::Internal::Util.decode_content} dispatches to `decode_sse`.
        #
        # @param res [Anthropic::APIResponse]
        # @return [Anthropic::APIResponse]
        private def adapt_stream_response(res)
          Anthropic::APIResponse.new(
            status: res.status,
            headers: res.headers.merge("content-type" => "text/event-stream"),
            body: EventStream.to_sse(res.body),
            raw: res.raw,
            streaming: true,
            request: res.request
          )
        end

        # @api private
        #
        # Renames `inputTokens` in a CountTokens result to the `input_tokens` of
        # {Anthropic::Models::MessageTokensCount}.
        #
        # @param res [Anthropic::APIResponse]
        # @return [Anthropic::APIResponse]
        private def adapt_count_tokens_response(res)
          counted = Anthropic::Internal::Util.decode_content(res.headers, stream: res.buffer!.body)
          Anthropic::APIResponse.new(
            status: res.status,
            headers: res.headers.except("content-length"),
            body: JSON.generate(counted.transform_keys(inputTokens: :input_tokens)),
            raw: res.raw,
            request: res.request
          )
        end

        # @param aws_region [String, nil]
        #
        # @param aws_secret_key [String, nil]
        #
        # @param aws_access_key [String, nil]
        #
        # @param aws_session_token [String, nil]
        #
        # @param aws_profile [String, nil]
        #
        # @return [Array<String, Aws::CredentialProvider>]
        #
        private def resolve_region_and_credentials(
          aws_region:,
          aws_secret_key:,
          aws_access_key:,
          aws_session_token:,
          aws_profile:
        )
          client_options = {
            access_key_id: aws_access_key,
            secret_access_key: aws_secret_key,
            session_token: aws_session_token,
            profile: aws_profile
          }
          (client_options[:region] = aws_region) unless aws_region.nil?

          bedrock_client = Aws::BedrockRuntime::Client.new(client_options)
          [bedrock_client.config.region, bedrock_client.config.credentials]
        end

        # @private
        #
        # Fail fast at request-build time on routes Bedrock does not support.
        #
        # @param request_components [Hash{Symbol=>Object}]
        # @return [void]
        private def validate_bedrock_request!(request_components)
          # Id-parameterized routes pass `path` as an Array whose first element
          # is the format string (e.g. `["v1/messages/batches/%1$s", id]`).
          path = Array(request_components[:path]).first.to_s
          beta = request_components.dig(:qualifiers, :beta) == "true" || path.include?("?beta=true")
          case path
          in %r{^v1/messages/batches}
            message = "The Batch API is not supported in Bedrock yet"
            raise NotImplementedError.new(message)
          in %r{v1/models(\?|\z)} if beta
            # rubocop:disable Layout/LineLength
            message = "Please instead use https://docs.anthropic.com/en/api/claude-on-amazon-bedrock#list-available-models to list available models on Bedrock."
            # rubocop:enable Layout/LineLength
            raise NotImplementedError.new(message)
          in %r{^v1/user_profiles}
            raise NotImplementedError.new("User profiles are not supported on Bedrock.")
          in %r{^v1/organizations}
            raise NotImplementedError.new("Managing an organization is not supported on Bedrock.")
          else
          end
        end

        # @api private
        #
        # Rewrites the canonical Anthropic request into Bedrock's shape — moves
        # the `anthropic-version` and `anthropic-beta` headers into the body, moves the
        # `anthropic-user-profile-id` header of a Messages request into the
        # body and drops it from a token counting request, drops
        # `:model`/`:stream` from the body and retargets the URL to
        # `/model/{model}/invoke[-with-response-stream]`, or to
        # `/model/{model}/count-tokens` with the body wrapped for CountTokens.
        # Called from {#provider_middleware}, so user middleware sees the canonical
        # request. Pure: the incoming request, its body, and its URI are never
        # mutated (they are reused across retry attempts).
        #
        # @param req [Anthropic::APIRequest]
        # @return [Anthropic::APIRequest]
        private def adapt_request(req)
          version = req.headers["anthropic-version"]
          req = req.with(headers: req.headers.except("anthropic-version"))
          body = req.body
          return req unless body.is_a?(Hash)

          body = body.transform_keys("anthropic-beta": :anthropic_beta)
          body[:anthropic_version] ||= version if version

          beta_headers = req.headers.select { |name, _| name.to_s.casecmp?("anthropic-beta") }
          req = req.with(headers: req.headers.except(*beta_headers.keys))
          betas = beta_headers.values.join(",").split(",").map(&:strip).reject(&:empty?).uniq
          unless betas.empty?
            body_betas = [*body[:anthropic_beta], *body.delete("anthropic_beta")]
            body[:anthropic_beta] = body_betas + (betas - body_betas.map(&:to_s))
          end

          path = req.url.path.to_s
          query = req.url.query
          count_tokens = count_tokens_request?(req)
          messages_route = path.end_with?("/v1/messages") && (query.nil? || query == "beta=true")

          return req.with(body: body) unless count_tokens || (req.method == :post && messages_route)

          profile_headers, headers = req.headers.partition do |name, _|
            name.to_s.casecmp?("anthropic-user-profile-id")
          end
          user_profile_id = profile_headers.last&.last
          unless user_profile_id.to_s.empty?
            unless count_tokens || body.keys.any? { _1.to_s == "user_profile_id" }
              body[:user_profile_id] = user_profile_id
            end
            req = req.with(headers: headers.to_h)
          end

          model = Anthropic::Internal::Util.encode_path(body.delete(:model).to_s)
          stream = body.delete(:stream) || false
          action =
            if count_tokens
              "count-tokens"
            else
              stream ? "invoke-with-response-stream" : "invoke"
            end
          model_path = "model/#{model}/#{action}"
          # Servers and proxies collapse an empty segment and resolve a dot segment,
          # some of them after dropping the segment's `;` parameters.
          problem =
            if model.empty? || model.start_with?(";")
              "an empty path parameter"
            elsif model == "." || model == ".." || model.start_with?(".;", "..;")
              "the dot segment #{model.inspect}"
            end
          if problem
            raise ArgumentError.new(
              "The request was not sent: path #{model_path.inspect} has #{problem}, " \
              "which would send it to a different URL"
            )
          end

          url = req.url.dup
          url.path = path.sub(%r{v1/messages(/count_tokens)?\z}, model_path)
          url.query = nil

          req = req.with(body: body, url: url)
          count_tokens ? adapt_count_tokens_request(req) : req
        end

        # @api private
        #
        # Whether the request counts tokens, before {#adapt_request} rewrites it.
        #
        # @param req [Anthropic::APIRequest]
        # @return [Boolean]
        private def count_tokens_request?(req)
          return false unless req.method == :post && req.body.is_a?(Hash)
          return false unless req.url.query.nil? || req.url.query == "beta=true"

          req.url.path.to_s.end_with?("/v1/messages/count_tokens")
        end

        # @api private
        #
        # Wraps the InvokeModel body of a token counting request for CountTokens.
        #
        # @param req [Anthropic::APIRequest]
        # @return [Anthropic::APIRequest]
        private def adapt_count_tokens_request(req)
          # `extra_body` keeps string keys, which would be sent beside the symbol keys set below.
          body = req.body.transform_keys("max_tokens" => :max_tokens, "thinking" => :thinking)
          budget_tokens = body.dig(:thinking, :budget_tokens) || body.dig(:thinking, "budget_tokens")
          # `count_tokens` has no `max_tokens` param, but Bedrock answers 400 when the body has none,
          # or one that is not above the thinking budget.
          body[:max_tokens] ||= [1024, budget_tokens.to_i + 1].max

          wrapped = {input: {invokeModel: {body: Base64.strict_encode64(JSON.generate(body))}}}
          req.with(
            # Encoded here, because a redirected leg comes back through
            # {#adapt_request} and a Hash would gain `anthropic_version` beside `input`.
            body: StringIO.new(JSON.generate(wrapped))
          )
        end
      end
    end
  end
end
