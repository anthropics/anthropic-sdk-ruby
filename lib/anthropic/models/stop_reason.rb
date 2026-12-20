# frozen_string_literal: true

module Anthropic
  module Models
    module StopReason
      extend Anthropic::Internal::Type::Enum

      END_TURN = :end_turn
      MAX_TOKENS = :max_tokens
      STOP_SEQUENCE = :stop_sequence
      TOOL_USE = :tool_use
      PAUSE_TURN = :pause_turn
      REFUSAL = :refusal
      MODEL_CONTEXT_WINDOW_EXCEEDED = :model_context_window_exceeded
      SCHEMA_ENFORCEMENT_FAILED = :schema_enforcement_failed

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
