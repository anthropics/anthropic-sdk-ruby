# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          module Threads
            class BedrockEventListParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::Threads::BedrockEventListParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # Unique identifier of the session the thread belongs to.
              sig { returns(String) }
              attr_accessor :session_id

              # Thread ID to list events for.
              sig { returns(String) }
              attr_accessor :thread_id

              # Maximum results per page. Default 1000, maximum 1000.
              sig { returns(T.nilable(Integer)) }
              attr_reader :limit

              sig { params(limit: Integer).void }
              attr_writer :limit

              # Opaque pagination cursor from a previous response's `next_page`. Forward-only.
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
                  session_id: String,
                  thread_id: String,
                  limit: Integer,
                  page: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # Unique identifier of the session the thread belongs to.
                session_id:,
                # Thread ID to list events for.
                thread_id:,
                # Maximum results per page. Default 1000, maximum 1000.
                limit: nil,
                # Opaque pagination cursor from a previous response's `next_page`. Forward-only.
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
                    session_id: String,
                    thread_id: String,
                    limit: Integer,
                    page: String,
                    betas:
                      T::Array[
                        T.any(Anthropic::AnthropicBeta::OrSymbol, String)
                      ],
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
end
