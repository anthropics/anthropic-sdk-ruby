# typed: strong

module Anthropic
  module Helpers
    module Bedrock
      class MantleClient < Anthropic::Client
        sig { returns(T.nilable(String)) }
        attr_reader :aws_region

        sig { returns(Anthropic::Resources::Messages) }
        attr_reader :messages

        sig { returns(Anthropic::Resources::Beta) }
        attr_reader :beta

        sig do
          params(
            api_key: T.nilable(String),
            aws_access_key: T.nilable(String),
            aws_secret_access_key: T.nilable(String),
            aws_session_token: T.nilable(String),
            aws_profile: T.nilable(String),
            aws_region: T.nilable(String),
            skip_auth: T::Boolean,
            base_url: T.nilable(String),
            max_retries: Integer,
            timeout: T.nilable(Float),
            initial_retry_delay: Float,
            max_retry_delay: Float,
            middleware: T.nilable(Anthropic::Middleware::EntryOrArray),
            open_telemetry:
              T.nilable(T.any(T::Boolean, Anthropic::Internal::AnyHash))
          ).returns(T.attached_class)
        end
        def self.new(
          api_key: nil,
          aws_access_key: nil,
          aws_secret_access_key: nil,
          aws_session_token: nil,
          aws_profile: nil,
          aws_region: nil,
          skip_auth: false,
          base_url: nil,
          max_retries: Anthropic::Client::DEFAULT_MAX_RETRIES,
          # Request timeout in seconds. Defaults to
          # `Anthropic::Client::DEFAULT_TIMEOUT_IN_SECONDS` when `nil`.
          timeout: nil,
          initial_retry_delay: Anthropic::Client::DEFAULT_INITIAL_RETRY_DELAY,
          max_retry_delay: Anthropic::Client::DEFAULT_MAX_RETRY_DELAY,
          # Per-attempt HTTP around-middleware. See {Anthropic::Middleware}. The user
          # profile ID moves into the body and the request is SigV4-signed per
          # attempt, after user middleware.
          middleware: nil,
          # OpenTelemetry tracing of this client's API calls. See {Anthropic::Client}.
          open_telemetry: nil
        )
        end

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

        sig { returns(T.noreturn) }
        def organization
        end

        # @api private
        sig { override.returns(Anthropic::Middleware::Entry) }
        private def provider_middleware
        end

        # @api private
        sig do
          params(req: Anthropic::APIRequest).returns(Anthropic::APIRequest)
        end
        private def adapt_request(req)
        end
      end
    end
  end
end
