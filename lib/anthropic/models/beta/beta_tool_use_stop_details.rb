# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaToolUseStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :tool_use]
        required :type, const: :tool_use

        # @!method initialize(type: :tool_use)
        #   The model called one or more tools.
        #
        #   @param type [Symbol, :tool_use]
      end
    end

    BetaToolUseStopDetails = Beta::BetaToolUseStopDetails
  end
end
