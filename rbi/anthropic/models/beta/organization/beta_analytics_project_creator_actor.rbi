# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsProjectCreatorActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor,
                Anthropic::Internal::AnyHash
              )
            end

          # Email address of the user
          sig { returns(String) }
          attr_accessor :email_address

          # Actor type. Always `user_actor`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Tagged user identifier (e.g. `user_...`)
          sig { returns(String) }
          attr_accessor :user_id

          # The user who created the project, identified by user ID and email address.
          sig do
            params(
              email_address: String,
              user_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Email address of the user
            email_address:,
            # Tagged user identifier (e.g. `user_...`)
            user_id:,
            # Actor type. Always `user_actor`.
            type: :user_actor
          )
          end

          sig do
            override.returns(
              { email_address: String, type: Symbol, user_id: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
