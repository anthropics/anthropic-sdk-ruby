# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMultiagentCoordinator < Anthropic::Internal::Type::BaseModel
          # @!attribute agents
          #   Agents the coordinator may spawn as session threads, each resolved to a specific
          #   version.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentReference>]
          required :agents,
                   -> { Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::BetaManagedAgentsAgentReference] }

          # @!attribute type
          #
          #   @return [Symbol, :coordinator]
          required :type, const: :coordinator

          # @!method initialize(agents:, type: :coordinator)
          #   Resolved coordinator topology with a concrete agent roster.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator}
          #   for more details.
          #
          #   @param agents [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentReference>] Agents the coordinator may spawn as session threads, each resolved to a specific
          #
          #   @param type [Symbol, :coordinator]
        end
      end
    end
  end
end
