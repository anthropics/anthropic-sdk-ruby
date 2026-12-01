# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockMemoryStoreListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockMemoryStoreListParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Return only memory stores created at or after this time (inclusive).
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_gte

          sig { params(created_at_gte: Time).void }
          attr_writer :created_at_gte

          # Return only memory stores created at or before this time.
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_lte

          sig { params(created_at_lte: Time).void }
          attr_writer :created_at_lte

          # When true, returns only memory stores that the caller created. Default: false.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :created_by_me

          sig { params(created_by_me: T::Boolean).void }
          attr_writer :created_by_me

          # Include archived stores in results. Defaults to false.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :include_archived

          sig { params(include_archived: T::Boolean).void }
          attr_writer :include_archived

          # Maximum number of stores to return per page. Default 20, maximum 100.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Opaque pagination cursor from a previous response. It doesn't carry filters:
          # resend them with every request.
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
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              created_at_gte: Time,
              created_at_lte: Time,
              created_by_me: T::Boolean,
              include_archived: T::Boolean,
              limit: Integer,
              page: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Return only memory stores created at or after this time (inclusive).
            created_at_gte: nil,
            # Return only memory stores created at or before this time.
            created_at_lte: nil,
            # When true, returns only memory stores that the caller created. Default: false.
            created_by_me: nil,
            # Include archived stores in results. Defaults to false.
            include_archived: nil,
            # Maximum number of stores to return per page. Default 20, maximum 100.
            limit: nil,
            # Opaque pagination cursor from a previous response. It doesn't carry filters:
            # resend them with every request.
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
                created_at_gte: Time,
                created_at_lte: Time,
                created_by_me: T::Boolean,
                include_archived: T::Boolean,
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
