# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMessageEventParams < Anthropic::Internal::Type::BaseModel
            # @!attribute content
            #   Array of content blocks for the user message.
            #
            #   @return [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock>]
            required :content,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock
                       ]
                     }

            # @!attribute type
            #
            #   @return [Symbol, :"user.message"]
            required :type, const: :"user.message"

            # @!method initialize(content:, type: :"user.message")
            #   Parameters for sending a user message to the session.
            #
            #   @param content [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock>] Array of content blocks for the user message.
            #
            #   @param type [Symbol, :"user.message"]
          end
        end
      end
    end
  end
end
