# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed,
                Anthropic::Internal::AnyHash
              )
            end

          # The id of the `user.mcp_skill_confirmation` event that gave the approval.
          sig { returns(String) }
          attr_accessor :confirmation_id

          sig { returns(Symbol) }
          attr_accessor :type

          # The client already approved this version of the MCP skill in this session. The
          # agent can read the skill, and evaluated_permission is "allow".
          sig do
            params(confirmation_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The id of the `user.mcp_skill_confirmation` event that gave the approval.
            confirmation_id:,
            type: :previously_confirmed
          )
          end

          sig { override.returns({ confirmation_id: String, type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
