# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaModelContextWindowExceededStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :model_context_window_exceeded]
        required :type, const: :model_context_window_exceeded

        # @!method initialize(type: :model_context_window_exceeded)
        #   The turn filled the model's context window.
        #
        #   @param type [Symbol, :model_context_window_exceeded]
      end
    end

    BetaModelContextWindowExceededStopDetails = Beta::BetaModelContextWindowExceededStopDetails
  end
end
