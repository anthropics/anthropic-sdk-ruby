# typed: strong

module Anthropic
  module Models
    # The organization can only send requests that are billed to a customer through
    # Linked billing. This request doesn't bill a user profile, or it bills one that's
    # linked to the organization itself. Set `billing_policy.bill_to` to
    # `"user_profile"` and name the customer's user profile in the
    # `anthropic-user-profile-id` header.
    class LinkedBillingRequiredError < Anthropic::Errors::PermissionDeniedError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::LinkedBillingRequiredErrorDetails) }
      def details
      end
    end
  end
end
