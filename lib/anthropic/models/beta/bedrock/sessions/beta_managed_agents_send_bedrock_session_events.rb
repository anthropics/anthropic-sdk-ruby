# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents#send_
          class BetaManagedAgentsSendBedrockSessionEvents < Anthropic::Internal::Type::BaseModel
            # @!attribute data
            #   Sent events
            #
            #   @return [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent>]
            required :data,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent
                       ]
                     }

            # @!method initialize(data:)
            #   Events that were successfully sent to the session.
            #
            #   @param data [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent>] Sent events
          end
        end
      end
    end
  end
end
