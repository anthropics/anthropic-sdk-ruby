# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemAgent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the agent.
          #
          #   @return [String]
          required :id, String

          # @!attribute version
          #   Version of the agent the session was created from.
          #
          #   @return [Integer]
          required :version, Integer

          # @!method initialize(id:, version:)
          #   The agent of a `session` in the list of sessions on Amazon Bedrock: its ID and
          #   version only.
          #
          #   @param id [String] Unique identifier of the agent.
          #
          #   @param version [Integer] Version of the agent the session was created from.
        end
      end
    end
  end
end
