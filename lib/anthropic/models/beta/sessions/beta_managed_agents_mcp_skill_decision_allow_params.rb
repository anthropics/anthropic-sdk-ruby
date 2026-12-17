# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionAllowParams < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :allow]
          required :type, const: :allow

          # @!method initialize(type: :allow)
          #   Allows the read.
          #
          #   @param type [Symbol, :allow]
        end
      end
    end
  end
end
