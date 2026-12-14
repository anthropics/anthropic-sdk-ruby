# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDeletedOrganizationWebhookEndpoint < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDeletedOrganizationWebhookEndpoint,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `webhook_endpoint_id` instead; `id` always has the same value.
          #
          # ID of the deleted webhook endpoint.
          sig { returns(String) }
          attr_accessor :id

          # Always `webhook_endpoint_deleted`.
          sig { returns(Symbol) }
          attr_accessor :type

          # ID of the deleted webhook endpoint.
          sig { returns(String) }
          attr_accessor :webhook_endpoint_id

          # A deleted organization webhook endpoint.
          sig do
            params(
              id: String,
              webhook_endpoint_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the deleted webhook endpoint.
            id:,
            # ID of the deleted webhook endpoint.
            webhook_endpoint_id:,
            # Always `webhook_endpoint_deleted`.
            type: :webhook_endpoint_deleted
          )
          end

          sig do
            override.returns(
              { id: String, type: Symbol, webhook_endpoint_id: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
