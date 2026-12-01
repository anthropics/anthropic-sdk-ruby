# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockMCPElicitationCancel < Anthropic::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :cancel]
            required :type, const: :cancel

            # @!method initialize(type: :cancel)
            #   The person left without choosing. The tool call ends with an error result.
            #
            #   @param type [Symbol, :cancel]
          end
        end
      end
    end
  end
end
