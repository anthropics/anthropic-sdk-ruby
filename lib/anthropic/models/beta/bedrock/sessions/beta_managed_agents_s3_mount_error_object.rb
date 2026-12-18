# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsS3MountErrorObject < Anthropic::Internal::Type::BaseModel
            # @!attribute message
            #   Human-readable error description.
            #
            #   @return [String]
            required :message, String

            # @!attribute path
            #   The `mount_path` of the entry that failed. Null when it could not be identified.
            #
            #   @return [String, nil]
            required :path, String, nil?: true

            # @!attribute retry_status
            #   What the client should do next. Always `exhausted`. Fix the cause, if there is
            #   one, before trying again. This error can end a running turn with the stop reason
            #   `retries_exhausted`. To retry, send a new message, which tries the mounts and
            #   copies again. Messages the session already accepted are kept, so do not send
            #   them again. If the session is already idle, it keeps its stop reason, and no
            #   `session.status_idle` event follows. If the sandbox stopped while a tool call
            #   was running and the retry fails too, create a new session.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal]
            required :retry_status,
                     union: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject::RetryStatus
                     }

            # @!attribute type
            #
            #   @return [Symbol, :s3_mount_error]
            required :type, const: :s3_mount_error

            # @!method initialize(message:, path:, retry_status:, type: :s3_mount_error)
            #   A mount failed, and no more specific error type describes the cause. It can also
            #   be sent, with a null `path`, when the sandbox is not ready in time. No tool runs
            #   in the sandbox until it starts successfully.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject}
            #   for more details.
            #
            #   @param message [String] Human-readable error description.
            #
            #   @param path [String, nil] The `mount_path` of the entry that failed. Null when it could not be identified.
            #
            #   @param retry_status [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal] What the client should do next. Always `exhausted`.
            #
            #   @param type [Symbol, :s3_mount_error]

            # What the client should do next. Always `exhausted`. Fix the cause, if there is
            # one, before trying again. This error can end a running turn with the stop reason
            # `retries_exhausted`. To retry, send a new message, which tries the mounts and
            # copies again. Messages the session already accepted are kept, so do not send
            # them again. If the session is already idle, it keeps its stop reason, and no
            # `session.status_idle` event follows. If the sandbox stopped while a tool call
            # was running and the retry fails too, create a new session.
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject#retry_status
            module RetryStatus
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.
              variant :retrying, -> { Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying }

              # This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.
              variant :exhausted, -> { Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted }

              # The session encountered a terminal error and will transition to `terminated` state.
              variant :terminal, -> { Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal }

              module Type
                extend Anthropic::Internal::Type::Enum

                RETRYING = :retrying
                EXHAUSTED = :exhausted
                TERMINAL = :terminal

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject::RetryStatus::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal]
              def self.new(type:, **args)
                case type.to_sym
                when :retrying
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying.new(**args)
                when :exhausted
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted.new(**args)
                when :terminal
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal.new(**args)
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
