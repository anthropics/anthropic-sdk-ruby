# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockSessionErrorEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Variants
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
                    Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject::OrHash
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Variants,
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
                    Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject,
                    Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                UNKNOWN_ERROR =
                  T.let(
                    :unknown_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MODEL_OVERLOADED_ERROR =
                  T.let(
                    :model_overloaded_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MODEL_RATE_LIMITED_ERROR =
                  T.let(
                    :model_rate_limited_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MODEL_REQUEST_FAILED_ERROR =
                  T.let(
                    :model_request_failed_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MCP_CONNECTION_FAILED_ERROR =
                  T.let(
                    :mcp_connection_failed_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MCP_AUTHENTICATION_FAILED_ERROR =
                  T.let(
                    :mcp_authentication_failed_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                TOOL_USE_LIMIT_REACHED_ERROR =
                  T.let(
                    :tool_use_limit_reached_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                COMPACTION_LIMIT_REACHED_ERROR =
                  T.let(
                    :compaction_limit_reached_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                S3_ACCESS_DENIED_ERROR =
                  T.let(
                    :s3_access_denied_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                S3_NOT_FOUND_ERROR =
                  T.let(
                    :s3_not_found_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                S3_MOUNT_ERROR =
                  T.let(
                    :s3_mount_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                S3_COPY_ERROR =
                  T.let(
                    :s3_copy_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                MOUNT_PATH_CONFLICT_ERROR =
                  T.let(
                    :mount_path_conflict_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )
                WORKING_DIRECTORY_ERROR =
                  T.let(
                    :working_directory_error,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Variants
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type::OrSymbol,
                  message: String,
                  retry_status:
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal::OrHash
                    ),
                  mcp_server_name: String,
                  path: T.nilable(String)
                ).returns(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Variants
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
                # The `mount_path` of the entry that failed. Null when it could not be identified.
                path: nil
              )
              end
            end
          end
        end
      end
    end
  end
end
