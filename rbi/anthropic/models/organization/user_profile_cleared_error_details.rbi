# typed: strong

module Anthropic
  module Models
    module Organization
      class UserProfileClearedErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::UserProfileClearedErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # An earlier delete of a user profile removed it from the Workspace, and a user
        # profile can't be attached to that Workspace again. Create a new Workspace for
        # the user profile.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :user_profile_cleared)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
