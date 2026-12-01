# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockSessionListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockSessionListParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Filter sessions created with this agent ID.
          sig { returns(T.nilable(String)) }
          attr_reader :agent_id

          sig { params(agent_id: String).void }
          attr_writer :agent_id

          # Filter by agent version. Only applies when `agent_id` is also set.
          sig { returns(T.nilable(Integer)) }
          attr_reader :agent_version

          sig { params(agent_version: Integer).void }
          attr_writer :agent_version

          # Return sessions created after this time (exclusive).
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_gt

          sig { params(created_at_gt: Time).void }
          attr_writer :created_at_gt

          # Return sessions created at or after this time (inclusive).
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_gte

          sig { params(created_at_gte: Time).void }
          attr_writer :created_at_gte

          # Return sessions created before this time (exclusive).
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_lt

          sig { params(created_at_lt: Time).void }
          attr_writer :created_at_lt

          # Return sessions created at or before this time (inclusive).
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at_lte

          sig { params(created_at_lte: Time).void }
          attr_writer :created_at_lte

          # When true, returns only sessions that the caller created. Default: false.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :created_by_me

          sig { params(created_by_me: T::Boolean).void }
          attr_writer :created_by_me

          # When true, includes archived sessions. Default: false (exclude archived).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :include_archived

          sig { params(include_archived: T::Boolean).void }
          attr_writer :include_archived

          # Maximum results per page. Default 100, maximum 100.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Filter sessions whose resources contain a `memory_store` with this memory store
          # ID.
          sig { returns(T.nilable(String)) }
          attr_reader :memory_store_id

          sig { params(memory_store_id: String).void }
          attr_writer :memory_store_id

          # Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
          # first).
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::OrSymbol
              )
            )
          end
          attr_reader :order

          sig do
            params(
              order:
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::OrSymbol
            ).void
          end
          attr_writer :order

          # Opaque pagination cursor from a previous response.
          sig { returns(T.nilable(String)) }
          attr_reader :page

          sig { params(page: String).void }
          attr_writer :page

          # Filter by session status. Repeat the parameter to match any of multiple
          # statuses.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::OrSymbol
                ]
              )
            )
          end
          attr_reader :statuses

          sig do
            params(
              statuses:
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::OrSymbol
                ]
            ).void
          end
          attr_writer :statuses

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
              agent_version: Integer,
              created_at_gt: Time,
              created_at_gte: Time,
              created_at_lt: Time,
              created_at_lte: Time,
              created_by_me: T::Boolean,
              include_archived: T::Boolean,
              limit: Integer,
              memory_store_id: String,
              order:
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::OrSymbol,
              page: String,
              statuses:
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::OrSymbol
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Filter sessions created with this agent ID.
            agent_id: nil,
            # Filter by agent version. Only applies when `agent_id` is also set.
            agent_version: nil,
            # Return sessions created after this time (exclusive).
            created_at_gt: nil,
            # Return sessions created at or after this time (inclusive).
            created_at_gte: nil,
            # Return sessions created before this time (exclusive).
            created_at_lt: nil,
            # Return sessions created at or before this time (inclusive).
            created_at_lte: nil,
            # When true, returns only sessions that the caller created. Default: false.
            created_by_me: nil,
            # When true, includes archived sessions. Default: false (exclude archived).
            include_archived: nil,
            # Maximum results per page. Default 100, maximum 100.
            limit: nil,
            # Filter sessions whose resources contain a `memory_store` with this memory store
            # ID.
            memory_store_id: nil,
            # Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
            # first).
            order: nil,
            # Opaque pagination cursor from a previous response.
            page: nil,
            # Filter by session status. Repeat the parameter to match any of multiple
            # statuses.
            statuses: nil,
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
                agent_version: Integer,
                created_at_gt: Time,
                created_at_gte: Time,
                created_at_lt: Time,
                created_at_lte: Time,
                created_by_me: T::Boolean,
                include_archived: T::Boolean,
                limit: Integer,
                memory_store_id: String,
                order:
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::OrSymbol,
                page: String,
                statuses:
                  T::Array[
                    Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::OrSymbol
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
          # first).
          module Order
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Order
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ASC =
              T.let(
                :asc,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::TaggedSymbol
              )
            DESC =
              T.let(
                :desc,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Status
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Transient error occurred, retrying automatically.
            RESCHEDULING =
              T.let(
                :rescheduling,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::TaggedSymbol
              )

            # Agent is actively executing.
            RUNNING =
              T.let(
                :running,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::TaggedSymbol
              )

            # Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
            IDLE =
              T.let(
                :idle,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::TaggedSymbol
              )

            # Session has ended, either due to an error or completion.
            TERMINATED =
              T.let(
                :terminated,
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
