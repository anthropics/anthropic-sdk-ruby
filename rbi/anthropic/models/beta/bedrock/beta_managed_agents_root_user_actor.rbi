# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsRootUserActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor,
                Anthropic::Internal::AnyHash
              )
            end

          # The root user's ARN.
          sig { returns(String) }
          attr_accessor :arn

          sig { returns(Symbol) }
          attr_accessor :type

          # The root user of an AWS account.
          sig { params(arn: String, type: Symbol).returns(T.attached_class) }
          def self.new(
            # The root user's ARN.
            arn:,
            type: :root_user_actor
          )
          end

          sig { override.returns({ arn: String, type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
