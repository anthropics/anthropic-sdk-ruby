# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMultiagentCoordinatorParams < Anthropic::Internal::Type::BaseModel
          # @!attribute agents
          #   Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is
          #   an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or
          #   `{"type":"self"}` to allow recursive self-invocation. Entries must reference
          #   distinct agents (after resolving `self` and string forms); at most one `self`.
          #   No two entries can name agents with the same name, in any letter case.
          #   Referenced agents must exist, must not be archived, and must not themselves have
          #   `multiagent` set (depth limit 1).
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::BetaManagedAgentsMultiagentSelfParams, String>]
          required :agents,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentRosterEntryParams
                     ]
                   }

          # @!attribute type
          #
          #   @return [Symbol, :coordinator]
          required :type, const: :coordinator

          # @!method initialize(agents:, type: :coordinator)
          #   A coordinator topology: the session's primary thread orchestrates work by
          #   spawning session threads, each running an agent drawn from the `agents` roster.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams}
          #   for more details.
          #
          #   @param agents [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::BetaManagedAgentsMultiagentSelfParams, String>] Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is
          #
          #   @param type [Symbol, :coordinator]
        end
      end
    end
  end
end
