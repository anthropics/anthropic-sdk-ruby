# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsWorkingDirectoryErrorObject < Anthropic::Internal::Type::BaseModel
            # @!attribute message
            #   Human-readable error description.
            #
            #   @return [String]
            required :message, String

            # @!attribute path
            #   The session's `working_directory`. Null when it could not be identified.
            #
            #   @return [String, nil]
            required :path, String, nil?: true

            # @!attribute retry_status
            #   What the client should do next. Always `exhausted`. Create a new session with
            #   another path, or change the sandbox. This error can end a running turn with the
            #   stop reason `retries_exhausted`. If the session is already idle, it keeps its
            #   stop reason, and no `session.status_idle` event follows.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal]
            required :retry_status,
                     union: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject::RetryStatus
                     }

            # @!attribute type
            #
            #   @return [Symbol, :working_directory_error]
            required :type, const: :working_directory_error

            # @!method initialize(message:, path:, retry_status:, type: :working_directory_error)
            #   `working_directory` does not exist, and the user the session's tools run as may
            #   not create it. A retry cannot clear it: create a new session with another path,
            #   or change the sandbox.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject}
            #   for more details.
            #
            #   @param message [String] Human-readable error description.
            #
            #   @param path [String, nil] The session's `working_directory`. Null when it could not be identified.
            #
            #   @param retry_status [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal] What the client should do next. Always `exhausted`. Create a new session with an
            #
            #   @param type [Symbol, :working_directory_error]

            # What the client should do next. Always `exhausted`. Create a new session with
            # another path, or change the sandbox. This error can end a running turn with the
            # stop reason `retries_exhausted`. If the session is already idle, it keeps its
            # stop reason, and no `session.status_idle` event follows.
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject#retry_status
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
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject::RetryStatus::Type, String]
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
