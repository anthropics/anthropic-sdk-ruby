# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionDenyParams < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :deny]
          required :type, const: :deny

          # @!attribute message
          #   Optional text that tells the agent why the read was denied. Maximum 10,000
          #   characters.
          #
          #   @return [String, nil]
          optional :message, String, nil?: true

          # @!method initialize(message: nil, type: :deny)
          #   Denies the read. The agent receives an error result instead.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams}
          #   for more details.
          #
          #   @param message [String, nil] Optional text that tells the agent why the read was denied.
          #
          #   @param type [Symbol, :deny]
        end
      end
    end
  end
end
