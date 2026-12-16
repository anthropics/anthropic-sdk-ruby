# typed: strong

module Anthropic
  module Helpers
    module Bedrock
      class Client < Anthropic::Client
        sig { returns(String) }
        attr_reader :aws_region

        sig { returns(Anthropic::Resources::Messages) }
        attr_reader :messages

        sig { returns(Beta) }
        attr_reader :beta

        sig { returns(T.noreturn) }
        def models
        end

        # @api private
        sig { returns(T::Boolean) }
        def message_threads?
        end

        sig { returns(T.noreturn) }
        def files
        end

        sig { returns(T.noreturn) }
        def skills
        end

        sig { returns(T.noreturn) }
        def user_profiles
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

        # @api private
        sig do
          params(res: Anthropic::APIResponse).returns(Anthropic::APIResponse)
        end
        private def adapt_count_tokens_response(res)
        end

        # @api private
        sig do
          params(req: Anthropic::APIRequest).returns(Anthropic::APIRequest)
        end
        private def adapt_request(req)
        end

        # @api private
        sig { params(req: Anthropic::APIRequest).returns(T::Boolean) }
        private def count_tokens_request?(req)
        end

        # @api private
        sig do
          params(req: Anthropic::APIRequest).returns(Anthropic::APIRequest)
        end
        private def adapt_count_tokens_request(req)
        end

        # @api private
        sig do
          params(req: Anthropic::APIRequest).returns(Anthropic::APIRequest)
        end
        private def sign_request(req)
        end

        sig do
          params(
            aws_region: T.nilable(String),
            aws_access_key: T.nilable(String),
            aws_secret_key: T.nilable(String),
            aws_session_token: T.nilable(String),
            aws_profile: T.nilable(String)
          ).returns(T::Array[T.anything])
        end
        private def resolve_region_and_credentials(
          aws_region:,
          aws_access_key:,
          aws_secret_key:,
          aws_session_token:,
          aws_profile:
        )
        end

        sig do
          params(
            aws_region: T.nilable(String),
            base_url: T.nilable(String),
            max_retries: Integer,
            timeout: T.nilable(Float),
            initial_retry_delay: Float,
            max_retry_delay: Float,
            aws_access_key: T.nilable(String),
            aws_secret_key: T.nilable(String),
            aws_session_token: T.nilable(String),
            aws_profile: T.nilable(String),
            api_key: T.nilable(String),
            middleware: T.nilable(Anthropic::Middleware::EntryOrArray),
            open_telemetry:
              T.nilable(T.any(T::Boolean, Anthropic::Internal::AnyHash))
          ).returns(T.attached_class)
        end
        def self.new(
          aws_region: nil,
          base_url: nil,
          max_retries: Anthropic::Client::DEFAULT_MAX_RETRIES,
          # Request timeout in seconds. Defaults to
          # `Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS` when `nil`.
          timeout: nil,
          initial_retry_delay: Anthropic::Client::DEFAULT_INITIAL_RETRY_DELAY,
          max_retry_delay: Anthropic::Client::DEFAULT_MAX_RETRY_DELAY,
          aws_access_key: nil,
          aws_secret_key: nil,
          aws_session_token: nil,
          aws_profile: nil,
          api_key: nil,
          # Per-attempt HTTP around-middleware. Middleware sees the canonical
          # Anthropic request shape; the Bedrock URL rewrite and SigV4 signing
          # happen inside the continuation, per attempt.
          middleware: nil,
          # OpenTelemetry tracing of this client's API calls. See {Anthropic::Client}.
          open_telemetry: nil
        )
        end

        class Beta < Anthropic::Resources::Beta
          sig { returns(Anthropic::Resources::Beta::Bedrock::BedrockAgents) }
          attr_reader :agents

          sig { returns(Anthropic::Resources::Beta::Bedrock::BedrockSessions) }
          attr_reader :sessions

          sig do
            returns(Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores)
          end
          attr_reader :memory_stores
        end
        private_constant :Beta
      end
    end
  end
end
