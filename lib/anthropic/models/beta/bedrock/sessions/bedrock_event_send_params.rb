# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents#send_
          class BedrockEventSendParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute session_id
            #   Session ID to send events to.
            #
            #   @return [String]
            required :session_id, String

            # @!attribute events
            #   Events to send to the `session`, applied in order. Maximum 1000 events.
            #
            #   @return [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams>]
            required :events,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams
                       ]
                     }

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(session_id:, events:, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventSendParams} for more
            #   details.
            #
            #   @param session_id [String] Session ID to send events to.
            #
            #   @param events [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams>] Events to send to the `session`, applied in order. Maximum 1000 events.
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
