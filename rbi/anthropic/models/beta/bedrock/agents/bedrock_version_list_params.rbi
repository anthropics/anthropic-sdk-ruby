# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Agents
          class BedrockVersionListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Agents::BedrockVersionListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # Agent ID to list versions for.
            sig { returns(String) }
            attr_accessor :agent_id

            # Maximum results per page. Default 20, maximum 100.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # Opaque pagination cursor.
            sig { returns(T.nilable(String)) }
            attr_reader :page

            sig { params(page: String).void }
            attr_writer :page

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
                agent_id: String,
                limit: Integer,
                page: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Agent ID to list versions for.
              agent_id:,
              # Maximum results per page. Default 20, maximum 100.
              limit: nil,
              # Opaque pagination cursor.
              page: nil,
              # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  agent_id: String,
                  limit: Integer,
                  page: String,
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
