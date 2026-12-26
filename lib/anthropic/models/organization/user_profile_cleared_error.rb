# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # An earlier delete of a user profile removed it from the Workspace, and a user
      # profile can't be attached to that Workspace again. Create a new Workspace for
      # the user profile.
      class UserProfileClearedError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :user_profile_cleared]

        # @return [Anthropic::Models::Organization::UserProfileClearedErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Organization::UserProfileClearedErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
