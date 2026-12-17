# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillsSkippedErrorObject < Anthropic::Internal::Type::BaseModel
          # @!attribute mcp_server_name
          #   Name of the MCP server whose skills were skipped.
          #
          #   @return [String]
          required :mcp_server_name, String

          # @!attribute message
          #   Human-readable error description.
          #
          #   @return [String]
          required :message, String

          # @!attribute retry_status
          #   What the client should do next.
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal]
          required :retry_status,
                   union: -> {
                     Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject::RetryStatus
                   }

          # @!attribute type
          #
          #   @return [Symbol, :mcp_skills_skipped_error]
          required :type, const: :mcp_skills_skipped_error

          # @!method initialize(mcp_server_name:, message:, retry_status:, type: :mcp_skills_skipped_error)
          #   The agent is missing some or all of an MCP server's skills. The server's tools
          #   aren't affected.
          #
          #   @param mcp_server_name [String] Name of the MCP server whose skills were skipped.
          #
          #   @param message [String] Human-readable error description.
          #
          #   @param retry_status [Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal] What the client should do next.
          #
          #   @param type [Symbol, :mcp_skills_skipped_error]

          # What the client should do next.
          #
          # @see Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject#retry_status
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
            # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject::RetryStatus::Type, String]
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
