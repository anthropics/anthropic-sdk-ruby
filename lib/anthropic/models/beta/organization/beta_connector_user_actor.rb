# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorUserActor < Anthropic::Internal::Type::BaseModel
          # @!attribute email_address
          #   The member's email address; null if the account was deleted.
          #
          #   @return [String, nil]
          required :email_address, String, nil?: true

          # @!attribute name
          #   The member's full name; null if not set or the account was deleted.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute type
          #   Actor type. Always `user_actor`.
          #
          #   @return [Symbol, :user_actor]
          required :type, const: :user_actor

          # @!attribute user_id
          #   Tagged ID of the user (`user_` prefix).
          #
          #   @return [String]
          required :user_id, String

          # @!method initialize(email_address:, name:, user_id:, type: :user_actor)
          #   A member of the organization, by identity only: their user ID, name and email
          #   address.
          #
          #   @param email_address [String, nil] The member's email address; null if the account was deleted.
          #
          #   @param name [String, nil] The member's full name; null if not set or the account was deleted.
          #
          #   @param user_id [String] Tagged ID of the user (`user_` prefix).
          #
          #   @param type [Symbol, :user_actor] Actor type. Always `user_actor`.
        end
      end
    end
  end
end
