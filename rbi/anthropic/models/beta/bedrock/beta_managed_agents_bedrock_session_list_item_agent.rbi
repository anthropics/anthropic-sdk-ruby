# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemAgent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent.
          sig { returns(String) }
          attr_accessor :id

          # Version of the agent the session was created from.
          sig { returns(Integer) }
          attr_accessor :version

          # The agent of a `session` in the list of sessions on Amazon Bedrock: its ID and
          # version only.
          sig { params(id: String, version: Integer).returns(T.attached_class) }
          def self.new(
            # Unique identifier of the agent.
            id:,
            # Version of the agent the session was created from.
            version:
          )
          end

          sig { override.returns({ id: String, version: Integer }) }
          def to_hash
          end
        end
      end
    end
  end
end
