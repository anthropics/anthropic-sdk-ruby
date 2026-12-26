# frozen_string_literal: true

module Anthropic
  module Models
    # The organization can only send requests that are billed to a customer through
    # Linked billing. This request doesn't bill a user profile, or it bills one that's
    # linked to the organization itself. Set `billing_policy.bill_to` to
    # `"user_profile"` and name the customer's user profile in the
    # `anthropic-user-profile-id` header.
    class LinkedBillingRequiredError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :linked_billing_required]

      # @return [Anthropic::Models::LinkedBillingRequiredErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::LinkedBillingRequiredErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
