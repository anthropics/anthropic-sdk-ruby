# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockAgentRetrieveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockAgentRetrieveParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent to retrieve.
          sig { returns(String) }
          attr_accessor :agent_id

          # Agent version. Omit for the most recent version. Must be at least 1 if
          # specified.
          sig { returns(T.nilable(Integer)) }
          attr_reader :version

          sig { params(version: Integer).void }
          attr_writer :version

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
              agent_id: String,
              version: Integer,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the agent to retrieve.
            agent_id:,
            # Agent version. Omit for the most recent version. Must be at least 1 if
            # specified.
            version: nil,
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
                version: Integer,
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
