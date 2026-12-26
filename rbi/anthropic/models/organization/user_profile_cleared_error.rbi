# typed: strong

module Anthropic
  module Models
    module Organization
      # An earlier delete of a user profile removed it from the Workspace, and a user
      # profile can't be attached to that Workspace again. Create a new Workspace for
      # the user profile.
      class UserProfileClearedError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Organization::UserProfileClearedErrorDetails) }
        def details
        end
      end
    end
  end
end
