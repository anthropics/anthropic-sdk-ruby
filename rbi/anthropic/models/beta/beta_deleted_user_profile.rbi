# typed: strong

module Anthropic
  module Models
    BetaDeletedUserProfile = Beta::BetaDeletedUserProfile

    module Beta
      class BetaDeletedUserProfile < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaDeletedUserProfile,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use `user_profile_id` instead; `id` always has the same value.
        #
        # Identifier of the deleted user profile, prefixed `uprof_`.
        sig { returns(String) }
        attr_accessor :id

        # Object type. Always `user_profile_deleted`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Identifier of the deleted user profile, prefixed `uprof_`.
        sig { returns(String) }
        attr_accessor :user_profile_id

        sig do
          params(id: String, user_profile_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # Identifier of the deleted user profile, prefixed `uprof_`.
          id:,
          # Identifier of the deleted user profile, prefixed `uprof_`.
          user_profile_id:,
          # Object type. Always `user_profile_deleted`.
          type: :user_profile_deleted
        )
        end

        sig do
          override.returns(
            { id: String, type: Symbol, user_profile_id: String }
          )
        end
        def to_hash
        end
      end
    end
  end
end
