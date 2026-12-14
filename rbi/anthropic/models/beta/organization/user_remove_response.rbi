# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class UserRemoveResponse < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Models::Beta::Organization::UserRemoveResponse,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `user_id` instead; `id` always has the same value.
          #
          # ID of the User.
          sig { returns(String) }
          attr_accessor :id

          # Deleted object type.
          #
          # For Users, this is always `"user_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          # ID of the User.
          sig { returns(String) }
          attr_accessor :user_id

          sig do
            params(id: String, user_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the User.
            id:,
            # ID of the User.
            user_id:,
            # Deleted object type.
            #
            # For Users, this is always `"user_deleted"`.
            type: :user_deleted
          )
          end

          sig do
            override.returns({ id: String, type: Symbol, user_id: String })
          end
          def to_hash
          end
        end
      end
    end
  end
end
