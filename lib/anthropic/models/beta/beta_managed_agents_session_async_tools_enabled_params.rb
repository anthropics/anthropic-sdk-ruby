# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsSessionAsyncToolsEnabledParams < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :enabled]
        required :type, const: :enabled

        # @!method initialize(type: :enabled)
        #   The agent can keep working while its tool calls run.
        #
        #   @param type [Symbol, :enabled]
      end
    end

    BetaManagedAgentsSessionAsyncToolsEnabledParams = Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams
  end
end
