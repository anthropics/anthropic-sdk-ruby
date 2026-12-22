# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaStopDetails
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # Structured information about a refusal.
        variant :refusal, -> { Anthropic::Beta::BetaRefusalStopDetails }

        # The server paused the turn. The caller continues it by sending the request again with the response's content at the end of `messages` in an `assistant` message. That request also sends the token, or disables `resumption`.
        variant :pause_turn, -> { Anthropic::Beta::BetaPauseStopDetails }

        # The response reached `max_tokens`.
        variant :max_tokens, -> { Anthropic::Beta::BetaMaxTokensStopDetails }

        # The response reached the server timeout.
        variant :server_timeout, -> { Anthropic::Beta::BetaServerTimeoutStopDetails }

        # The model reached a natural stopping point.
        variant :end_turn, -> { Anthropic::Beta::BetaEndTurnStopDetails }

        # The model called one or more tools.
        variant :tool_use, -> { Anthropic::Beta::BetaToolUseStopDetails }

        # The model wrote a stop sequence.
        variant :stop_sequence, -> { Anthropic::Beta::BetaStopSequenceStopDetails }

        # The server compacted the conversation.
        variant :compaction, -> { Anthropic::Beta::BetaCompactionStopDetails }

        # The turn filled the model's context window.
        variant :model_context_window_exceeded,
                -> { Anthropic::Beta::BetaModelContextWindowExceededStopDetails }

        # The model's output didn't match your schema.
        variant :schema_enforcement_failed, -> { Anthropic::Beta::BetaSchemaEnforcementFailedStopDetails }

        module Type
          extend Anthropic::Internal::Type::Enum

          REFUSAL = :refusal
          PAUSE_TURN = :pause_turn
          MAX_TOKENS = :max_tokens
          SERVER_TIMEOUT = :server_timeout
          END_TURN = :end_turn
          TOOL_USE = :tool_use
          STOP_SEQUENCE = :stop_sequence
          COMPACTION = :compaction
          MODEL_CONTEXT_WINDOW_EXCEEDED = :model_context_window_exceeded
          SCHEMA_ENFORCEMENT_FAILED = :schema_enforcement_failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaRefusalStopDetails, Anthropic::Models::Beta::BetaPauseStopDetails, Anthropic::Models::Beta::BetaMaxTokensStopDetails, Anthropic::Models::Beta::BetaServerTimeoutStopDetails, Anthropic::Models::Beta::BetaEndTurnStopDetails, Anthropic::Models::Beta::BetaToolUseStopDetails, Anthropic::Models::Beta::BetaStopSequenceStopDetails, Anthropic::Models::Beta::BetaCompactionStopDetails, Anthropic::Models::Beta::BetaModelContextWindowExceededStopDetails, Anthropic::Models::Beta::BetaSchemaEnforcementFailedStopDetails)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaStopDetails} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaStopDetails::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Symbol, Anthropic::Models::Beta::BetaRefusalStopDetails::Category, nil] :category The policy category that triggered the refusal.
        #
        #   @option args [String, nil] :explanation Human-readable explanation of the refusal.
        #
        #   @option args [String, nil] :fallback_credit_token Opaque code that refunds the cache-miss cost when retrying this refused request…
        #
        #   @option args [Boolean, nil] :fallback_has_prefill_claim Whether the accompanying `fallback_credit_token` may be redeemed with the…
        #
        #   @option args [String, nil] :recommended_model The server's suggested retry target for this refusal.
        #
        #   @option args [Anthropic::Models::Beta::BetaResumptionAvailableOnOtherModel, Anthropic::Models::Beta::BetaResumptionUnavailable, nil, Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable] :resumption Whether another model can take over the turn with a token.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaRefusalStopDetails, Anthropic::Models::Beta::BetaPauseStopDetails, Anthropic::Models::Beta::BetaMaxTokensStopDetails, Anthropic::Models::Beta::BetaServerTimeoutStopDetails, Anthropic::Models::Beta::BetaEndTurnStopDetails, Anthropic::Models::Beta::BetaToolUseStopDetails, Anthropic::Models::Beta::BetaStopSequenceStopDetails, Anthropic::Models::Beta::BetaCompactionStopDetails, Anthropic::Models::Beta::BetaModelContextWindowExceededStopDetails, Anthropic::Models::Beta::BetaSchemaEnforcementFailedStopDetails]
        def self.new(type:, **args)
          case type.to_sym
          when :refusal
            Anthropic::Beta::BetaRefusalStopDetails.new(**args)
          when :pause_turn
            Anthropic::Beta::BetaPauseStopDetails.new(**args)
          when :max_tokens
            Anthropic::Beta::BetaMaxTokensStopDetails.new(**args)
          when :server_timeout
            Anthropic::Beta::BetaServerTimeoutStopDetails.new(**args)
          when :end_turn
            Anthropic::Beta::BetaEndTurnStopDetails.new(**args)
          when :tool_use
            Anthropic::Beta::BetaToolUseStopDetails.new(**args)
          when :stop_sequence
            Anthropic::Beta::BetaStopSequenceStopDetails.new(**args)
          when :compaction
            Anthropic::Beta::BetaCompactionStopDetails.new(**args)
          when :model_context_window_exceeded
            Anthropic::Beta::BetaModelContextWindowExceededStopDetails.new(**args)
          when :schema_enforcement_failed
            Anthropic::Beta::BetaSchemaEnforcementFailedStopDetails.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaStopDetails = Beta::BetaStopDetails
  end
end
