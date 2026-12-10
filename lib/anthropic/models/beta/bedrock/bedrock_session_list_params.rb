# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions#list
        class BedrockSessionListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute agent_id
          #   Filter sessions created with this agent ID.
          #
          #   @return [String, nil]
          optional :agent_id, String

          # @!attribute agent_version
          #   Filter by agent version. Only applies when `agent_id` is also set.
          #
          #   @return [Integer, nil]
          optional :agent_version, Integer

          # @!attribute created_at_gt
          #   Return sessions created after this time (exclusive).
          #
          #   @return [Time, nil]
          optional :created_at_gt, Time

          # @!attribute created_at_gte
          #   Return sessions created at or after this time (inclusive).
          #
          #   @return [Time, nil]
          optional :created_at_gte, Time

          # @!attribute created_at_lt
          #   Return sessions created before this time (exclusive).
          #
          #   @return [Time, nil]
          optional :created_at_lt, Time

          # @!attribute created_at_lte
          #   Return sessions created at or before this time (inclusive).
          #
          #   @return [Time, nil]
          optional :created_at_lte, Time

          # @!attribute created_by_me
          #   When true, returns only sessions that the caller created. Default: false.
          #
          #   @return [Boolean, nil]
          optional :created_by_me, Anthropic::Internal::Type::Boolean

          # @!attribute include_archived
          #   When true, includes archived sessions. Default: false (exclude archived).
          #
          #   @return [Boolean, nil]
          optional :include_archived, Anthropic::Internal::Type::Boolean

          # @!attribute limit
          #   Maximum results per page. Default 100, maximum 100.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute memory_store_id
          #   Filter sessions whose resources contain a `memory_store` with this memory store
          #   ID.
          #
          #   @return [String, nil]
          optional :memory_store_id, String

          # @!attribute order
          #   Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
          #   first).
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Order, nil]
          optional :order, enum: -> { Anthropic::Beta::Bedrock::BedrockSessionListParams::Order }

          # @!attribute page
          #   Opaque pagination cursor from a previous response.
          #
          #   @return [String, nil]
          optional :page, String

          # @!attribute statuses
          #   Filter by session status. Repeat the parameter to match any of multiple
          #   statuses.
          #
          #   @return [Array<Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Status>, nil]
          optional :statuses,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       enum: Anthropic::Beta::Bedrock::BedrockSessionListParams::Status
                     ]
                   }

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(agent_id: nil, agent_version: nil, created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, created_by_me: nil, include_archived: nil, limit: nil, memory_store_id: nil, order: nil, page: nil, statuses: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockSessionListParams} for more details.
          #
          #   @param agent_id [String] Filter sessions created with this agent ID.
          #
          #   @param agent_version [Integer] Filter by agent version. Only applies when `agent_id` is also set.
          #
          #   @param created_at_gt [Time] Return sessions created after this time (exclusive).
          #
          #   @param created_at_gte [Time] Return sessions created at or after this time (inclusive).
          #
          #   @param created_at_lt [Time] Return sessions created before this time (exclusive).
          #
          #   @param created_at_lte [Time] Return sessions created at or before this time (inclusive).
          #
          #   @param created_by_me [Boolean] When true, returns only sessions that the caller created. Default: false.
          #
          #   @param include_archived [Boolean] When true, includes archived sessions. Default: false (exclude archived).
          #
          #   @param limit [Integer] Maximum results per page. Default 100, maximum 100.
          #
          #   @param memory_store_id [String] Filter sessions whose resources contain a `memory_store` with this memory store
          #
          #   @param order [Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Order] Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
          #
          #   @param page [String] Opaque pagination cursor from a previous response.
          #
          #   @param statuses [Array<Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Status>] Filter by session status. Repeat the parameter to match any of multiple statuses
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

          # Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest
          # first).
          module Order
            extend Anthropic::Internal::Type::Enum

            ASC = :asc
            DESC = :desc

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Status
            extend Anthropic::Internal::Type::Enum

            # Transient error occurred, retrying automatically.
            RESCHEDULING = :rescheduling

            # Agent is actively executing.
            RUNNING = :running

            # Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
            IDLE = :idle

            # Session has ended, either due to an error or completion.
            TERMINATED = :terminated

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
