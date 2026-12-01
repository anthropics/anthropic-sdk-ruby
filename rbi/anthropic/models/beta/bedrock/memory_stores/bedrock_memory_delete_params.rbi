# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BedrockMemoryDeleteParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryDeleteParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # The ID of the memory store that holds the memory (`memstore_...`).
            sig { returns(String) }
            attr_accessor :memory_store_id

            # The ID of the memory to delete (`mem_...`).
            sig { returns(String) }
            attr_accessor :memory_id

            # Delete the memory only if its current `content_sha256` equals this value, given
            # as 64 lowercase hexadecimal characters. Omit it to delete unconditionally. If
            # the hashes differ, the request fails with HTTP status 409 and nothing is
            # deleted.
            sig { returns(T.nilable(String)) }
            attr_reader :expected_content_sha256

            sig { params(expected_content_sha256: String).void }
            attr_writer :expected_content_sha256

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
                memory_id: String,
                expected_content_sha256: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The ID of the memory store that holds the memory (`memstore_...`).
              memory_store_id:,
              # The ID of the memory to delete (`mem_...`).
              memory_id:,
              # Delete the memory only if its current `content_sha256` equals this value, given
              # as 64 lowercase hexadecimal characters. Omit it to delete unconditionally. If
              # the hashes differ, the request fails with HTTP status 409 and nothing is
              # deleted.
              expected_content_sha256: nil,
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
                  memory_id: String,
                  expected_content_sha256: String,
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
