# typed: strong

module Anthropic
  module Models
    BetaWebhookMemoryStoreArchivedEventData =
      Beta::BetaWebhookMemoryStoreArchivedEventData

    module Beta
      class BetaWebhookMemoryStoreArchivedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookMemoryStoreArchivedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID of the memory store that triggered the event.
        sig { returns(String) }
        attr_accessor :memory_store_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :workspace_id

        sig do
          params(
            id: String,
            memory_store_id: String,
            organization_id: String,
            workspace_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID of the memory store that triggered the event.
          memory_store_id:,
          organization_id:,
          workspace_id:,
          type: :"memory_store.archived"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              memory_store_id: String,
              organization_id: String,
              type: Symbol,
              workspace_id: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
