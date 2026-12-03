# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsProjectCreatorActor < Anthropic::Internal::Type::BaseModel
          # @!attribute email_address
          #   Email address of the user
          #
          #   @return [String]
          required :email_address, String

          # @!attribute type
          #   Actor type. Always `user_actor`.
          #
          #   @return [Symbol, :user_actor]
          required :type, const: :user_actor

          # @!attribute user_id
          #   Tagged user identifier (e.g. `user_...`)
          #
          #   @return [String]
          required :user_id, String

          # @!method initialize(email_address:, user_id:, type: :user_actor)
          #   The user who created the project, identified by user ID and email address.
          #
          #   @param email_address [String] Email address of the user
          #
          #   @param user_id [String] Tagged user identifier (e.g. `user_...`)
          #
          #   @param type [Symbol, :user_actor] Actor type. Always `user_actor`.
        end
      end
    end
  end
end
