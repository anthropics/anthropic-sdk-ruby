# typed: strong

module Anthropic
  module Models
    BetaWebhookExternalKeyRecoveredEventData =
      Beta::BetaWebhookExternalKeyRecoveredEventData

    module Beta
      class BetaWebhookExternalKeyRecoveredEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookExternalKeyRecoveredEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID (`ekey_...`) of the external key that stopped working or works again.
        sig { returns(String) }
        attr_accessor :external_key_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            id: String,
            external_key_id: String,
            organization_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID (`ekey_...`) of the external key that stopped working or works again.
          external_key_id:,
          organization_id:,
          type: :"external_key.recovered"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              external_key_id: String,
              organization_id: String,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
