# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents#list
          class BedrockEventListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute session_id
            #   Session ID to list events for.
            #
            #   @return [String]
            required :session_id, String

            # @!attribute created_at_gt
            #   Return events created after this time (exclusive). Compared against the event's
            #   `processed_at` value.
            #
            #   @return [Time, nil]
            optional :created_at_gt, Time

            # @!attribute created_at_gte
            #   Return events created at or after this time (inclusive). Compared against the
            #   event's `processed_at` value.
            #
            #   @return [Time, nil]
            optional :created_at_gte, Time

            # @!attribute created_at_lt
            #   Return events created before this time (exclusive). Compared against the event's
            #   `processed_at` value.
            #
            #   @return [Time, nil]
            optional :created_at_lt, Time

            # @!attribute created_at_lte
            #   Return events created at or before this time (inclusive). Compared against the
            #   event's `processed_at` value.
            #
            #   @return [Time, nil]
            optional :created_at_lte, Time

            # @!attribute limit
            #   Maximum results per page. Default 1000, maximum 1000.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute order
            #   Sort direction for results, ordered by the event's `processed_at`. Defaults to
            #   `asc` (chronological).
            #
            #   @return [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams::Order, nil]
            optional :order, enum: -> { Anthropic::Beta::Bedrock::Sessions::BedrockEventListParams::Order }

            # @!attribute page
            #   Opaque pagination cursor from a previous response's `next_page`.
            #
            #   @return [String, nil]
            optional :page, String

            # @!attribute types
            #   Filter by event type. Values match the `type` field on returned events (for
            #   example, `user.message` or `agent.tool_use`). Omit to return all event types. If
            #   the service does not support MCP elicitation, a request that names
            #   `agent.mcp_elicitation` or `user.mcp_elicitation_response` fails with a 400
            #   error. Send the request again without those types.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType>, nil]
            optional :types,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType
                       ]
                     }

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(session_id:, created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, limit: nil, order: nil, page: nil, types: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams} for more
            #   details.
            #
            #   @param session_id [String] Session ID to list events for.
            #
            #   @param created_at_gt [Time] Return events created after this time (exclusive). Compared against the event's
            #
            #   @param created_at_gte [Time] Return events created at or after this time (inclusive). Compared against the ev
            #
            #   @param created_at_lt [Time] Return events created before this time (exclusive). Compared against the event's
            #
            #   @param created_at_lte [Time] Return events created at or before this time (inclusive). Compared against the e
            #
            #   @param limit [Integer] Maximum results per page. Default 1000, maximum 1000.
            #
            #   @param order [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams::Order] Sort direction for results, ordered by the event's `processed_at`. Defaults to
            #
            #   @param page [String] Opaque pagination cursor from a previous response's `next_page`.
            #
            #   @param types [Array<Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType>] Filter by event type. Values match the `type` field on returned events (for exam
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

            # Sort direction for results, ordered by the event's `processed_at`. Defaults to
            # `asc` (chronological).
            module Order
              extend Anthropic::Internal::Type::Enum

              ASC = :asc
              DESC = :desc

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
