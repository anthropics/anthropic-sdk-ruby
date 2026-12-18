# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollmentUserActor < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor,
                  Anthropic::Internal::AnyHash
                )
              end

            # The member's email address; null if they have no verified one.
            sig { returns(T.nilable(String)) }
            attr_accessor :email_address

            sig { returns(Symbol) }
            attr_accessor :type

            # Tagged ID of the user (`user_` prefix).
            sig { returns(String) }
            attr_accessor :user_id

            # The member whose enrollment this is.
            sig do
              params(
                email_address: T.nilable(String),
                user_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The member's email address; null if they have no verified one.
              email_address:,
              # Tagged ID of the user (`user_` prefix).
              user_id:,
              type: :user_actor
            )
            end

            sig do
              override.returns(
                {
                  email_address: T.nilable(String),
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
end
