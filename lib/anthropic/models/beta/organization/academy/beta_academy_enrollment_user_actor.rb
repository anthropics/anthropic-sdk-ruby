# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollmentUserActor < Anthropic::Internal::Type::BaseModel
            # @!attribute email_address
            #   The member's email address; null if they have no verified one.
            #
            #   @return [String, nil]
            required :email_address, String, nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :user_actor]
            required :type, const: :user_actor

            # @!attribute user_id
            #   Tagged ID of the user (`user_` prefix).
            #
            #   @return [String]
            required :user_id, String

            # @!method initialize(email_address:, user_id:, type: :user_actor)
            #   The member whose enrollment this is.
            #
            #   @param email_address [String, nil] The member's email address; null if they have no verified one.
            #
            #   @param user_id [String] Tagged ID of the user (`user_` prefix).
            #
            #   @param type [Symbol, :user_actor]
          end
        end
      end
    end
  end
end
