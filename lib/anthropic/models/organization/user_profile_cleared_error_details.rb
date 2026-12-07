# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class UserProfileClearedErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :user_profile_cleared]
        required :error_code, const: :user_profile_cleared

        # @!method initialize(error_code: :user_profile_cleared)
        #   An earlier delete of a user profile removed it from the Workspace, and a user
        #   profile can't be attached to that Workspace again. Create a new Workspace for
        #   the user profile.
        #
        #   @param error_code [Symbol, :user_profile_cleared]
      end
    end
  end
end
