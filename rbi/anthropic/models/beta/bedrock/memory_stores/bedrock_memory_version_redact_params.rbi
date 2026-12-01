# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BedrockMemoryVersionRedactParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRedactParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # The ID of the memory store that holds the version (`memstore_...`).
            sig { returns(String) }
            attr_accessor :memory_store_id

            # The ID of the memory version to redact (`memver_...`).
            sig { returns(String) }
            attr_accessor :memory_version_id

            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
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
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

            sig do
              params(
                memory_store_id: String,
                memory_version_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The ID of the memory store that holds the version (`memstore_...`).
              memory_store_id:,
              # The ID of the memory version to redact (`memver_...`).
              memory_version_id:,
              # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  memory_store_id: String,
                  memory_version_id: String,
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
end
