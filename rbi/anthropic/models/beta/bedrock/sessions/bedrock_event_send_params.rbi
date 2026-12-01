# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BedrockEventSendParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BedrockEventSendParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # Session ID to send events to.
            sig { returns(String) }
            attr_accessor :session_id

            # Events to send to the `session`, applied in order. Maximum 1000 events.
            sig do
              returns(
                T::Array[
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams
                  )
                ]
              )
            end
            attr_accessor :events

            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            sig do
              returns(
                T.nilable(
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                )
              )
            end
            attr_reader :betas

            sig do
              params(
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

            sig do
              params(
                session_id: String,
                events:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams::OrHash
                    )
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Session ID to send events to.
              session_id:,
              # Events to send to the `session`, applied in order. Maximum 1000 events.
              events:,
              # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  session_id: String,
                  events:
                    T::Array[
                      T.any(
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams,
                        Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams,
                        Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams,
                        Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams,
                        Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams,
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams
                      )
                    ],
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
