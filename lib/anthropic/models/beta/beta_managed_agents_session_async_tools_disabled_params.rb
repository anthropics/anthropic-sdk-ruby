# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsSessionAsyncToolsDisabledParams < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :disabled]
        required :type, const: :disabled

        # @!method initialize(type: :disabled)
        #   The agent waits for the results of its tool calls before resuming work.
        #
        #   @param type [Symbol, :disabled]
      end
    end

    BetaManagedAgentsSessionAsyncToolsDisabledParams = Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams
  end
end
