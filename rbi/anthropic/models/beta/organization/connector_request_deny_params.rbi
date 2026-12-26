# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class ConnectorRequestDenyParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::ConnectorRequestDenyParams,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
          # same ID as `directory_connector.id` on Connector Requests and Connector Request
          # Blocks.
          sig { returns(String) }
          attr_accessor :directory_connector_id

          # Also set a Connector Request Block on the connector, so that members can no
          # longer ask for it. Defaults to `false`.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :block

          sig { params(block: T::Boolean).void }
          attr_writer :block

          # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
          # header.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              directory_connector_id: String,
              block: T::Boolean,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            # same ID as `directory_connector.id` on Connector Requests and Connector Request
            # Blocks.
            directory_connector_id:,
            # Also set a Connector Request Block on the connector, so that members can no
            # longer ask for it. Defaults to `false`.
            block: nil,
            # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                directory_connector_id: String,
                block: T::Boolean,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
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
