# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorUserActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorUserActor,
                Anthropic::Internal::AnyHash
              )
            end

          # The member's email address; null if the account was deleted.
          sig { returns(T.nilable(String)) }
          attr_accessor :email_address

          # The member's full name; null if not set or the account was deleted.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # Actor type. Always `user_actor`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Tagged ID of the user (`user_` prefix).
          sig { returns(String) }
          attr_accessor :user_id

          # A member of the organization, by identity only: their user ID, name and email
          # address.
          sig do
            params(
              email_address: T.nilable(String),
              name: T.nilable(String),
              user_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The member's email address; null if the account was deleted.
            email_address:,
            # The member's full name; null if not set or the account was deleted.
            name:,
            # Tagged ID of the user (`user_` prefix).
            user_id:,
            # Actor type. Always `user_actor`.
            type: :user_actor
          )
          end

          sig do
            override.returns(
              {
                email_address: T.nilable(String),
                name: T.nilable(String),
                type: Symbol,
                user_id: String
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
