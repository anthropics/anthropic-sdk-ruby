# typed: strong

module Anthropic
  module Models
    BetaWebhookSessionArchivedEventData =
      Beta::BetaWebhookSessionArchivedEventData

    module Beta
      # @deprecated This event is never sent. Use `session.status_terminated` instead.
      class BetaWebhookSessionArchivedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookSessionArchivedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :organization_id

        # ID of the session that triggered the event.
        sig { returns(String) }
        attr_accessor :session_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :workspace_id

        sig do
          params(
            id: String,
            organization_id: String,
            session_id: String,
            workspace_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          organization_id:,
          # ID of the session that triggered the event.
          session_id:,
          workspace_id:,
          type: :"session.archived"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              organization_id: String,
              session_id: String,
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
