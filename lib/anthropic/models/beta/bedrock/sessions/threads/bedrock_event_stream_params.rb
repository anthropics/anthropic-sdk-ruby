# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          module Threads
            # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads::BedrockEvents#stream_events
            class BedrockEventStreamParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute session_id
              #   Unique identifier of the session the thread belongs to.
              #
              #   @return [String]
              required :session_id, String

              # @!attribute thread_id
              #   Thread ID to stream events from.
              #
              #   @return [String]
              required :thread_id, String

              # @!attribute event_deltas
              #   When set, this connection also receives streaming deltas (`event_start`,
              #   `event_delta`) while an event is being produced, before the event itself
              #   arrives. Deltas are best-effort; when the final event is produced it carries the
              #   complete content. A model request that ends early (an error or interrupt)
              #   produces no final event — its terminal `span.model_request_end` closes the
              #   preview. Accepts one or more event types to preview and may be repeated:
              #   `agent.message` streams `content_delta` fragments; `agent.thinking` is
              #   start-only — a signal that the agent has begun extended thinking, concluded by
              #   the `agent.thinking` event itself. Only previews of the requested event types
              #   are sent.
              #
              #   @return [Array<Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType>, nil]
              optional :event_deltas,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           enum: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType
                         ]
                       }

              # @!attribute betas
              #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              #   header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(session_id:, thread_id:, event_deltas: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Bedrock::Sessions::Threads::BedrockEventStreamParams}
              #   for more details.
              #
              #   @param session_id [String] Unique identifier of the session the thread belongs to.
              #
              #   @param thread_id [String] Thread ID to stream events from.
              #
              #   @param event_deltas [Array<Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType>] When set, this connection also receives streaming deltas (`event_start`,
              #
              #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              #
              #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
            end
          end
        end
      end
    end
  end
end
