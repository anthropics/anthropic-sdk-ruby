# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsIAMUserActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor,
                Anthropic::Internal::AnyHash
              )
            end

          # The IAM user's ARN at the time of the request. Renaming the user changes its ARN
          # and not its ID.
          sig { returns(String) }
          attr_accessor :arn

          # The IAM user's unique ID.
          sig { returns(String) }
          attr_accessor :iam_user_id

          sig { returns(Symbol) }
          attr_accessor :type

          # An IAM user.
          sig do
            params(arn: String, iam_user_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The IAM user's ARN at the time of the request. Renaming the user changes its ARN
            # and not its ID.
            arn:,
            # The IAM user's unique ID.
            iam_user_id:,
            type: :iam_user_actor
          )
          end

          sig do
            override.returns({ arn: String, iam_user_id: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
