# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsSessionErrorEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute error
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBillingErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject]
          required :error, union: -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error }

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
          #   @param error [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBillingErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject]
          #
          #   @param processed_at [Time] Timestamp when the error occurred.
          #
          #   @param type [Symbol, :"session.error"]

          # @see Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent#error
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

            # The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.
            variant :billing_error, -> { Anthropic::Beta::Sessions::BetaManagedAgentsBillingErrorObject }

            # An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.
            variant :credential_host_unreachable_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject }

            # The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.
            variant :tool_use_limit_reached_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject }

            # The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.
            variant :compaction_limit_reached_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject }

            # The repository host rejected the credentials, or required credentials and received none.
            variant :repository_authentication_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject }

            # The repository host refused access to the repository.
            variant :repository_forbidden_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject }

            # The repository host reported the repository as not found.
            variant :repository_not_found_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject }

            # The requested branch or commit does not exist in the repository.
            variant :repository_checkout_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject }

            # The repository could not be cloned.
            variant :repository_clone_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject }

            # The agent went on without an image or document, because its URL could not be downloaded.
            variant :media_download_failed_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject }

            # The agent went on without an image or document, because its content could not be read.
            variant :media_processing_failed_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject }

            # The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.
            variant :image_dimensions_too_large_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject }

            # The agent went on without an image or document, because its File no longer exists or the session cannot access it.
            variant :file_not_found_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject }

            # The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.
            variant :media_rejected_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject }

            # The agent is missing some or all of an MCP server's skills. The server's tools aren't affected.
            variant :mcp_skills_skipped_error,
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject }

            module Type
              extend Anthropic::Internal::Type::Enum

              UNKNOWN_ERROR = :unknown_error
              MODEL_OVERLOADED_ERROR = :model_overloaded_error
              MODEL_RATE_LIMITED_ERROR = :model_rate_limited_error
              MODEL_REQUEST_FAILED_ERROR = :model_request_failed_error
              MCP_CONNECTION_FAILED_ERROR = :mcp_connection_failed_error
              MCP_AUTHENTICATION_FAILED_ERROR = :mcp_authentication_failed_error
              BILLING_ERROR = :billing_error
              CREDENTIAL_HOST_UNREACHABLE_ERROR = :credential_host_unreachable_error
              TOOL_USE_LIMIT_REACHED_ERROR = :tool_use_limit_reached_error
              COMPACTION_LIMIT_REACHED_ERROR = :compaction_limit_reached_error
              REPOSITORY_AUTHENTICATION_ERROR = :repository_authentication_error
              REPOSITORY_FORBIDDEN_ERROR = :repository_forbidden_error
              REPOSITORY_NOT_FOUND_ERROR = :repository_not_found_error
              REPOSITORY_CHECKOUT_ERROR = :repository_checkout_error
              REPOSITORY_CLONE_ERROR = :repository_clone_error
              MEDIA_DOWNLOAD_FAILED_ERROR = :media_download_failed_error
              MEDIA_PROCESSING_FAILED_ERROR = :media_processing_failed_error
              IMAGE_DIMENSIONS_TOO_LARGE_ERROR = :image_dimensions_too_large_error
              FILE_NOT_FOUND_ERROR = :file_not_found_error
              MEDIA_REJECTED_ERROR = :media_rejected_error
              MCP_SKILLS_SKIPPED_ERROR = :mcp_skills_skipped_error

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBillingErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :message Human-readable error description.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal] :retry_status What the client should do next.
            #
            #   @option args [String] :mcp_server_name Name of the MCP server that failed to connect.
            #
            #   @option args [String] :credential_id ID of the affected credential.
            #
            #   @option args [String] :vault_id ID of the vault containing the affected credential.
            #
            #   @option args [String, nil] :repository_url URL of the repository that could not be cloned.
            #
            #   @option args [Integer, nil] :content_index The block's zero-based position in that event's `content`.
            #
            #   @option args [String, nil] :event_id The `id` of the event whose `content` holds the block.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBillingErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject]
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
              when :billing_error
                Anthropic::Beta::Sessions::BetaManagedAgentsBillingErrorObject.new(**args)
              when :credential_host_unreachable_error
                Anthropic::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject.new(**args)
              when :tool_use_limit_reached_error
                Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject.new(**args)
              when :compaction_limit_reached_error
                Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject.new(**args)
              when :repository_authentication_error
                Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject.new(**args)
              when :repository_forbidden_error
                Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject.new(**args)
              when :repository_not_found_error
                Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject.new(**args)
              when :repository_checkout_error
                Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject.new(**args)
              when :repository_clone_error
                Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject.new(**args)
              when :media_download_failed_error
                Anthropic::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject.new(**args)
              when :media_processing_failed_error
                Anthropic::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject.new(**args)
              when :image_dimensions_too_large_error
                Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject.new(**args)
              when :file_not_found_error
                Anthropic::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject.new(**args)
              when :media_rejected_error
                Anthropic::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject.new(**args)
              when :mcp_skills_skipped_error
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject.new(**args)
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
