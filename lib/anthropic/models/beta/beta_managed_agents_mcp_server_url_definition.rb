# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPServerURLDefinition < Anthropic::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute skills
        #   Whether the agent can read this server's skills.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabled, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabled, nil]
        required :skills, union: -> { Anthropic::Beta::BetaManagedAgentsMCPSkills }, nil?: true

        # @!attribute type
        #
        #   @return [Symbol, :url]
        required :type, const: :url

        # @!attribute url
        #
        #   @return [String]
        required :url, String, sensitive: true

        # @!method initialize(name:, skills:, url:, type: :url)
        #   URL-based MCP server connection as returned in API responses.
        #
        #   @param name [String]
        #
        #   @param skills [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabled, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabled, nil] Whether the agent can read this server's skills.
        #
        #   @param url [String]
        #
        #   @param type [Symbol, :url]
      end
    end

    BetaManagedAgentsMCPServerURLDefinition = Beta::BetaManagedAgentsMCPServerURLDefinition
  end
end
