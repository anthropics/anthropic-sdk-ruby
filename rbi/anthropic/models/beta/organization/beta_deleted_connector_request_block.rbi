# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDeletedConnectorRequestBlock < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDeletedConnectorRequestBlock,
                Anthropic::Internal::AnyHash
              )
            end

          # The directory connector whose block was removed (prefixed `mcpd_`).
          sig { returns(String) }
          attr_accessor :directory_connector_id

          # Object type. Always `connector_request_block_deleted`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(directory_connector_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The directory connector whose block was removed (prefixed `mcpd_`).
            directory_connector_id:,
            # Object type. Always `connector_request_block_deleted`.
            type: :connector_request_block_deleted
          )
          end

          sig do
            override.returns({ directory_connector_id: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
