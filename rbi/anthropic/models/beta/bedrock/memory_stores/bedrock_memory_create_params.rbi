# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BedrockMemoryCreateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryCreateParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # The ID of the memory store to create the memory in (`memstore_...`).
            sig { returns(String) }
            attr_accessor :memory_store_id

            # The UTF-8 text content of the new memory. Pass `""` to create an empty memory.
            #
            # The maximum size is 100 kB (102,400 bytes).
            sig { returns(T.nilable(String)) }
            attr_accessor :content

            # The path of the new memory, such as `/projects/foo/notes.md`. Paths are
            # case-sensitive.
            #
            # A path starts with `/` and has 1 to 20 segments. A segment can't be empty and
            # can't be `.` or `..`. A path can't contain control characters, format
            # characters, or the line and paragraph separators U+2028 and U+2029. It must be
            # in Unicode Normalization Form C and at most 1,024 bytes long.
            sig { returns(String) }
            attr_accessor :path

            # Whether a `memory` or `memory_version` in the response includes its `content`.
            # Defaults to `full` on retrieve operations and to `basic` on list, create, and
            # update operations.
            #
            # With `full`, list operations return at most 20 items per page.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol
                )
              )
            end
            attr_reader :view

            sig do
              params(
                view:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol
              ).void
            end
            attr_writer :view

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
                content: T.nilable(String),
                path: String,
                view:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The ID of the memory store to create the memory in (`memstore_...`).
              memory_store_id:,
              # The UTF-8 text content of the new memory. Pass `""` to create an empty memory.
              #
              # The maximum size is 100 kB (102,400 bytes).
              content:,
              # The path of the new memory, such as `/projects/foo/notes.md`. Paths are
              # case-sensitive.
              #
              # A path starts with `/` and has 1 to 20 segments. A segment can't be empty and
              # can't be `.` or `..`. A path can't contain control characters, format
              # characters, or the line and paragraph separators U+2028 and U+2029. It must be
              # in Unicode Normalization Form C and at most 1,024 bytes long.
              path:,
              # Whether a `memory` or `memory_version` in the response includes its `content`.
              # Defaults to `full` on retrieve operations and to `basic` on list, create, and
              # update operations.
              #
              # With `full`, list operations return at most 20 items per page.
              view: nil,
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
                  content: T.nilable(String),
                  path: String,
                  view:
                    Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol,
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
