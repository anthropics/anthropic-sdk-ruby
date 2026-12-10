# frozen_string_literal: true

module Anthropic
  module Models
    class LinkedBillingRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :linked_billing_required]
      required :error_code, const: :linked_billing_required

      # @!method initialize(error_code: :linked_billing_required)
      #   The organization can only send requests that are billed to a customer through
      #   Linked billing. This request doesn't bill a user profile, or it bills one that's
      #   linked to the organization itself. Set `billing_policy.bill_to` to
      #   `"user_profile"` and name the customer's user profile in the
      #   `anthropic-user-profile-id` header.
      #
      #   @param error_code [Symbol, :linked_billing_required]
    end
  end
end
