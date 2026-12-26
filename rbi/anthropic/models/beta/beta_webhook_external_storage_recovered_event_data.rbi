# typed: strong

module Anthropic
  module Models
    BetaWebhookExternalStorageRecoveredEventData =
      Beta::BetaWebhookExternalStorageRecoveredEventData

    module Beta
      class BetaWebhookExternalStorageRecoveredEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookExternalStorageRecoveredEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check
        # or passes it again.
        sig { returns(String) }
        attr_accessor :external_storage_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            id: String,
            external_storage_id: String,
            organization_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check
          # or passes it again.
          external_storage_id:,
          organization_id:,
          type: :"external_storage.recovered"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              external_storage_id: String,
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
