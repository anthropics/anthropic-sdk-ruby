# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorSystemActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorSystemActor,
                Anthropic::Internal::AnyHash
              )
            end

          # Which Anthropic process acted: `default-connectors`, which adds an
          # organization's default connectors, or `connector-migration`, which turned the
          # organization's earlier Google integrations (Gmail, Google Calendar, Google
          # Drive) into connectors. Always set on a Connector.
          sig { returns(T.nilable(String)) }
          attr_accessor :service

          # Actor type. Always `system_actor`.
          sig { returns(Symbol) }
          attr_accessor :type

          # An automated Anthropic process, acting without a member or an API key.
          sig do
            params(service: T.nilable(String), type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Which Anthropic process acted: `default-connectors`, which adds an
            # organization's default connectors, or `connector-migration`, which turned the
            # organization's earlier Google integrations (Gmail, Google Calendar, Google
            # Drive) into connectors. Always set on a Connector.
            service:,
            # Actor type. Always `system_actor`.
            type: :system_actor
          )
          end

          sig { override.returns({ service: T.nilable(String), type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
