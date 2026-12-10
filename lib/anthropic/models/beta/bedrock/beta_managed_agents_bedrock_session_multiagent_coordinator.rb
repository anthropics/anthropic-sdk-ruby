# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionMultiagentCoordinator < Anthropic::Internal::Type::BaseModel
          # @!attribute agents
          #   Full `agent` definitions the coordinator may spawn as session threads.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent>]
          required :agents,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent
                     ]
                   }

          # @!attribute type
          #
          #   @return [Symbol, :coordinator]
          required :type, const: :coordinator

          # @!method initialize(agents:, type: :coordinator)
          #   Resolved coordinator topology with full agent definitions for each roster
          #   member.
          #
          #   @param agents [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent>] Full `agent` definitions the coordinator may spawn as session threads.
          #
          #   @param type [Symbol, :coordinator]
        end
      end
    end
  end
end
