# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module BetaManagedAgentsBedrockDeltaType
          extend Anthropic::Internal::Type::Enum

          AGENT_MESSAGE = :"agent.message"
          AGENT_THINKING = :"agent.thinking"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
