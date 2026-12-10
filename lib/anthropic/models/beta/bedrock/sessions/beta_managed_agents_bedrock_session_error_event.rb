# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockSessionErrorEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute error
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject]
            required :error,
                     union: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error
                     }

            # @!attribute processed_at
            #   Timestamp when the error occurred.
            #
            #   @return [Time]
            required :processed_at, Time

            # @!attribute type
            #
            #   @return [Symbol, :"session.error"]
            required :type, const: :"session.error"

            # @!method initialize(id:, error:, processed_at:, type: :"session.error")
            #   An error event indicating a problem occurred during session execution.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param error [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject]
            #
            #   @param processed_at [Time] Timestamp when the error occurred.
            #
            #   @param type [Symbol, :"session.error"]

            # @see Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent#error
            module Error
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.
              variant :unknown_error, -> { Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject }

              # The model is currently overloaded. Emitted after automatic retries are exhausted.
              variant :model_overloaded_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject }

              # The model request was rate-limited.
              variant :model_rate_limited_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject }

              # A model request failed for a reason other than overload or rate-limiting.
              variant :model_request_failed_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject }

              # Failed to connect to an MCP server.
              variant :mcp_connection_failed_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject }

              # Authentication to an MCP server failed.
              variant :mcp_authentication_failed_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject }

              # The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.
              variant :tool_use_limit_reached_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject }

              # The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.
              variant :compaction_limit_reached_error,
                      -> { Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject }

              # S3 refused the sandbox's execution role, or the bucket does not belong to the account that created the session. No tool runs in the sandbox until it starts successfully.
              variant :s3_access_denied_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject }

              # The bucket of a mount, or the object of a copy, does not exist. No tool runs in the sandbox until it starts successfully.
              variant :s3_not_found_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject }

              # A mount failed, and no more specific error type describes the cause. It can also be sent, with a null `path`, when the sandbox is not ready in time. No tool runs in the sandbox until it starts successfully.
              variant :s3_mount_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject }

              # A copy failed, and no more specific error type describes the cause. An object over the `s3_object` size limits is one such cause. No tool runs in the sandbox until it starts successfully.
              variant :s3_copy_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject }

              # The `mount_path` of an `s3_mount` or `s3_object` is at, above, or under a mount the sandbox already holds. An `s3_object` under storage kept for this session alone, such as AgentCore session storage, is not a conflict. A retry cannot clear the conflict: create a new session with another path, or change the sandbox.
              variant :mount_path_conflict_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject }

              # `working_directory` does not exist, and the user the session's tools run as may not create it. A retry cannot clear it: create a new session with another path, or change the sandbox.
              variant :working_directory_error,
                      -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject }

              module Type
                extend Anthropic::Internal::Type::Enum

                UNKNOWN_ERROR = :unknown_error
                MODEL_OVERLOADED_ERROR = :model_overloaded_error
                MODEL_RATE_LIMITED_ERROR = :model_rate_limited_error
                MODEL_REQUEST_FAILED_ERROR = :model_request_failed_error
                MCP_CONNECTION_FAILED_ERROR = :mcp_connection_failed_error
                MCP_AUTHENTICATION_FAILED_ERROR = :mcp_authentication_failed_error
                TOOL_USE_LIMIT_REACHED_ERROR = :tool_use_limit_reached_error
                COMPACTION_LIMIT_REACHED_ERROR = :compaction_limit_reached_error
                S3_ACCESS_DENIED_ERROR = :s3_access_denied_error
                S3_NOT_FOUND_ERROR = :s3_not_found_error
                S3_MOUNT_ERROR = :s3_mount_error
                S3_COPY_ERROR = :s3_copy_error
                MOUNT_PATH_CONFLICT_ERROR = :mount_path_conflict_error
                WORKING_DIRECTORY_ERROR = :working_directory_error

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error}
              # for more details.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent::Error::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String] :message Human-readable error description.
              #
              #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal] :retry_status What the client should do next.
              #
              #   @option args [String] :mcp_server_name Name of the MCP server that failed to connect.
              #
              #   @option args [String, nil] :path The `mount_path` of the entry that failed. Null when it could not be identified.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject]
              def self.new(type:, **args)
                case type.to_sym
                when :unknown_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject.new(**args)
                when :model_overloaded_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject.new(**args)
                when :model_rate_limited_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject.new(**args)
                when :model_request_failed_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject.new(**args)
                when :mcp_connection_failed_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject.new(**args)
                when :mcp_authentication_failed_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject.new(**args)
                when :tool_use_limit_reached_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject.new(**args)
                when :compaction_limit_reached_error
                  Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject.new(**args)
                when :s3_access_denied_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject.new(**args)
                when :s3_not_found_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject.new(**args)
                when :s3_mount_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject.new(**args)
                when :s3_copy_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject.new(**args)
                when :mount_path_conflict_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject.new(
                    **args
                  )
                when :working_directory_error
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject.new(**args)
                else
                  raise ArgumentError, "unknown type: #{type}"
                end
              end
            end
          end
        end
      end
    end
  end
end
