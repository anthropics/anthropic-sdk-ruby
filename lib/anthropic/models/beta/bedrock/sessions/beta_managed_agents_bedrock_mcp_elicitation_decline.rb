# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockMCPElicitationDecline < Anthropic::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :decline]
            required :type, const: :decline

            # @!method initialize(type: :decline)
            #   The person said no. The tool call ends with an error result.
            #
            #   @param type [Symbol, :decline]
          end
        end
      end
    end
  end
end
