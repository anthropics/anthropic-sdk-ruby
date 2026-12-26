# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequestBlock < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorRequestBlock,
                Anthropic::Internal::AnyHash
              )
            end

          # RFC 3339 datetime string: when the block was last set. Setting a block through
          # this API when one is already present does not change it, and an owner who
          # declines the connector with a block again in claude.ai moves it.
          sig { returns(Time) }
          attr_accessor :created_at

          # The blocked directory connector. When the connector directory does not show the
          # listing to the organization, only `id` is set.
          sig { returns(Anthropic::Beta::Organization::BetaDirectoryConnector) }
          attr_reader :directory_connector

          sig do
            params(
              directory_connector:
                Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash
            ).void
          end
          attr_writer :directory_connector

          # Object type. Always `connector_request_block`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Stops the organization's members from asking for one directory connector. It has
          # no ID of its own and is addressed by `directory_connector.id`.
          sig do
            params(
              created_at: Time,
              directory_connector:
                Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # RFC 3339 datetime string: when the block was last set. Setting a block through
            # this API when one is already present does not change it, and an owner who
            # declines the connector with a block again in claude.ai moves it.
            created_at:,
            # The blocked directory connector. When the connector directory does not show the
            # listing to the organization, only `id` is set.
            directory_connector:,
            # Object type. Always `connector_request_block`.
            type: :connector_request_block
          )
          end

          sig do
            override.returns(
              {
                created_at: Time,
                directory_connector:
                  Anthropic::Beta::Organization::BetaDirectoryConnector,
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
end
