# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsRoleActor < Anthropic::Internal::Type::BaseModel
          # @!attribute arn
          #   The IAM role's ARN.
          #
          #   @return [String]
          required :arn, String

          # @!attribute role_id
          #   The IAM role's unique ID.
          #
          #   @return [String]
          required :role_id, String

          # @!attribute type
          #
          #   @return [Symbol, :role_actor]
          required :type, const: :role_actor

          # @!method initialize(arn:, role_id:, type: :role_actor)
          #   An IAM role.
          #
          #   @param arn [String] The IAM role's ARN.
          #
          #   @param role_id [String] The IAM role's unique ID.
          #
          #   @param type [Symbol, :role_actor]
        end
      end
    end
  end
end
