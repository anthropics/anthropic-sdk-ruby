# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsRoleActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor,
                Anthropic::Internal::AnyHash
              )
            end

          # The IAM role's ARN.
          sig { returns(String) }
          attr_accessor :arn

          # The IAM role's unique ID.
          sig { returns(String) }
          attr_accessor :role_id

          sig { returns(Symbol) }
          attr_accessor :type

          # An IAM role.
          sig do
            params(arn: String, role_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The IAM role's ARN.
            arn:,
            # The IAM role's unique ID.
            role_id:,
            type: :role_actor
          )
          end

          sig do
            override.returns({ arn: String, role_id: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
