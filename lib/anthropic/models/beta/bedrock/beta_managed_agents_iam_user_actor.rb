# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsIAMUserActor < Anthropic::Internal::Type::BaseModel
          # @!attribute arn
          #   The IAM user's ARN at the time of the request. Renaming the user changes its ARN
          #   and not its ID.
          #
          #   @return [String]
          required :arn, String

          # @!attribute iam_user_id
          #   The IAM user's unique ID.
          #
          #   @return [String]
          required :iam_user_id, String

          # @!attribute type
          #
          #   @return [Symbol, :iam_user_actor]
          required :type, const: :iam_user_actor

          # @!method initialize(arn:, iam_user_id:, type: :iam_user_actor)
          #   An IAM user.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor} for more
          #   details.
          #
          #   @param arn [String] The IAM user's ARN at the time of the request.
          #
          #   @param iam_user_id [String] The IAM user's unique ID.
          #
          #   @param type [Symbol, :iam_user_actor]
        end
      end
    end
  end
end
