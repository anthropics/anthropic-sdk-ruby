# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::Webhooks#delete
        class BetaDeletedOrganizationWebhookEndpoint < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `webhook_endpoint_id` instead; `id` always has the same value.
          #
          #   ID of the deleted webhook endpoint.
          #
          #   @return [String]
          required :id, String

          # @!attribute type
          #   Always `webhook_endpoint_deleted`.
          #
          #   @return [Symbol, :webhook_endpoint_deleted]
          required :type, const: :webhook_endpoint_deleted

          # @!attribute webhook_endpoint_id
          #   ID of the deleted webhook endpoint.
          #
          #   @return [String]
          required :webhook_endpoint_id, String

          # @!method initialize(id:, webhook_endpoint_id:, type: :webhook_endpoint_deleted)
          #   A deleted organization webhook endpoint.
          #
          #   @param id [String] ID of the deleted webhook endpoint.
          #
          #   @param webhook_endpoint_id [String] ID of the deleted webhook endpoint.
          #
          #   @param type [Symbol, :webhook_endpoint_deleted] Always `webhook_endpoint_deleted`.
        end
      end
    end
  end
end
