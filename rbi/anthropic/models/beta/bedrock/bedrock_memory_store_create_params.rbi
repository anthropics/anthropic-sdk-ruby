# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockMemoryStoreCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockMemoryStoreCreateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # The name of the memory store, 1 to 255 characters long, without control
          # characters. Names don't have to be unique. Shown to the agent in sessions that
          # attach the store.
          sig { returns(String) }
          attr_accessor :name

          # Where the store's memories are kept. Omitted and null mean
          # `{"type": "managed"}`. Can't be changed after create.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend
              )
            )
          end
          attr_reader :backend

          sig do
            params(
              backend:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend::OrHash
                )
            ).void
          end
          attr_writer :backend

          # Free-text description of what the store contains, up to 1,024 characters. Shown
          # to the agent in sessions that attach the store, so word it to be useful to the
          # agent.
          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          # Key-value pairs for your own use. At most 16 pairs, keys up to 64 characters,
          # values up to 512 characters.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :metadata

          sig { params(metadata: T::Hash[Symbol, String]).void }
          attr_writer :metadata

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
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              name: String,
              backend:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend::OrHash
                ),
              description: String,
              metadata: T::Hash[Symbol, String],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The name of the memory store, 1 to 255 characters long, without control
            # characters. Names don't have to be unique. Shown to the agent in sessions that
            # attach the store.
            name:,
            # Where the store's memories are kept. Omitted and null mean
            # `{"type": "managed"}`. Can't be changed after create.
            backend: nil,
            # Free-text description of what the store contains, up to 1,024 characters. Shown
            # to the agent in sessions that attach the store, so word it to be useful to the
            # agent.
            description: nil,
            # Key-value pairs for your own use. At most 16 pairs, keys up to 64 characters,
            # values up to 512 characters.
            metadata: nil,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                name: String,
                backend:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend
                  ),
                description: String,
                metadata: T::Hash[Symbol, String],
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
