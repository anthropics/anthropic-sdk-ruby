# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsSessionErrorEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          sig do
            returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Variants
            )
          end
          attr_accessor :error

          # Timestamp when the error occurred.
          sig { returns(Time) }
          attr_accessor :processed_at

          sig { returns(Symbol) }
          attr_accessor :type

          # An error event indicating a problem occurred during session execution.
          sig do
            params(
              id: String,
              error:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsBillingErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject::OrHash
                ),
              processed_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            error:,
            # Timestamp when the error occurred.
            processed_at:,
            type: :"session.error"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                error:
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Variants,
                processed_at: Time,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          module Error
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsBillingErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              UNKNOWN_ERROR =
                T.let(
                  :unknown_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MODEL_OVERLOADED_ERROR =
                T.let(
                  :model_overloaded_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MODEL_RATE_LIMITED_ERROR =
                T.let(
                  :model_rate_limited_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MODEL_REQUEST_FAILED_ERROR =
                T.let(
                  :model_request_failed_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MCP_CONNECTION_FAILED_ERROR =
                T.let(
                  :mcp_connection_failed_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MCP_AUTHENTICATION_FAILED_ERROR =
                T.let(
                  :mcp_authentication_failed_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              BILLING_ERROR =
                T.let(
                  :billing_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              CREDENTIAL_HOST_UNREACHABLE_ERROR =
                T.let(
                  :credential_host_unreachable_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              TOOL_USE_LIMIT_REACHED_ERROR =
                T.let(
                  :tool_use_limit_reached_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              COMPACTION_LIMIT_REACHED_ERROR =
                T.let(
                  :compaction_limit_reached_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              REPOSITORY_AUTHENTICATION_ERROR =
                T.let(
                  :repository_authentication_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              REPOSITORY_FORBIDDEN_ERROR =
                T.let(
                  :repository_forbidden_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              REPOSITORY_NOT_FOUND_ERROR =
                T.let(
                  :repository_not_found_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              REPOSITORY_CHECKOUT_ERROR =
                T.let(
                  :repository_checkout_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              REPOSITORY_CLONE_ERROR =
                T.let(
                  :repository_clone_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MEDIA_DOWNLOAD_FAILED_ERROR =
                T.let(
                  :media_download_failed_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MEDIA_PROCESSING_FAILED_ERROR =
                T.let(
                  :media_processing_failed_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              IMAGE_DIMENSIONS_TOO_LARGE_ERROR =
                T.let(
                  :image_dimensions_too_large_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              FILE_NOT_FOUND_ERROR =
                T.let(
                  :file_not_found_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MEDIA_REJECTED_ERROR =
                T.let(
                  :media_rejected_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )
              MCP_SKILLS_SKIPPED_ERROR =
                T.let(
                  :mcp_skills_skipped_error,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type::OrSymbol,
                message: String,
                retry_status:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal::OrHash
                  ),
                mcp_server_name: String,
                credential_id: String,
                vault_id: String,
                repository_url: T.nilable(String),
                content_index: T.nilable(Integer),
                event_id: T.nilable(String)
              ).returns(
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Variants
              )
            end
            def self.new(
              type:,
              # Human-readable error description.
              message:,
              # What the client should do next.
              retry_status:,
              # Name of the MCP server that failed to connect.
              mcp_server_name: nil,
              # ID of the affected credential.
              credential_id: nil,
              # ID of the vault containing the affected credential.
              vault_id: nil,
              # URL of the repository that could not be cloned. Null when it could not be
              # identified.
              repository_url: nil,
              # The block's zero-based position in that event's `content`. Null when the
              # position is not known.
              content_index: nil,
              # The `id` of the event whose `content` holds the block. Null when the event is
              # not known.
              event_id: nil
            )
            end
          end
        end
      end
    end
  end
end
