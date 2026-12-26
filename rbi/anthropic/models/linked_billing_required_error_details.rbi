# typed: strong

module Anthropic
  module Models
    class LinkedBillingRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::LinkedBillingRequiredErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The organization can only send requests that are billed to a customer through
      # Linked billing. This request doesn't bill a user profile, or it bills one that's
      # linked to the organization itself. Set `billing_policy.bill_to` to
      # `"user_profile"` and name the customer's user profile in the
      # `anthropic-user-profile-id` header.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :linked_billing_required)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
