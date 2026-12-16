# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsRootUserActor < Anthropic::Internal::Type::BaseModel
          # @!attribute arn
          #   The root user's ARN.
          #
          #   @return [String]
          required :arn, String

          # @!attribute type
          #
          #   @return [Symbol, :root_user_actor]
          required :type, const: :root_user_actor

          # @!method initialize(arn:, type: :root_user_actor)
          #   The root user of an AWS account.
          #
          #   @param arn [String] The root user's ARN.
          #
          #   @param type [Symbol, :root_user_actor]
        end
      end
    end
  end
end
