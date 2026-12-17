# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class EventSendParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::EventSendParams,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :session_id

          # Events to send to the `session`.
          sig do
            returns(
              T::Array[
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolResultEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams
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
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          sig { returns(T.nilable(String)) }
          attr_reader :workspace_id

          sig { params(workspace_id: String).void }
          attr_writer :workspace_id

          sig do
            params(
              session_id: String,
              events:
                T::Array[
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserToolResultEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams::OrHash
                  )
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            session_id:,
            # Events to send to the `session`.
            events:,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            # Optional header to select the Workspace for this request. The value is a
            # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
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
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserToolResultEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams
                    )
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                workspace_id: String,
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
