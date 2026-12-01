# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgentListItemModel < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   The model that will power your agent.
          #
          #   See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
          #   details and options.
          #
          #   @return [Symbol, String, Anthropic::Models::Beta::BetaManagedAgentsModel]
          required :id, union: -> { Anthropic::Beta::BetaManagedAgentsModel }

          # @!method initialize(id:)
          #   The model of an `agent` in a list on Amazon Bedrock: its ID only. Retrieve the
          #   agent to read the model's other settings.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel}
          #   for more details.
          #
          #   @param id [Symbol, String, Anthropic::Models::Beta::BetaManagedAgentsModel] The model that will power your agent.
        end
      end
    end
  end
end
