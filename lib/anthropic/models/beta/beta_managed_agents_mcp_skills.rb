# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # Whether the agent can read an MCP server's skills.
      module BetaManagedAgentsMCPSkills
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The agent can read this server's skills.
        variant :enabled, -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabled }

        # The agent cannot read this server's skills.
        variant :disabled, -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabled }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabled, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabled)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsMCPSkills::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfig] :default_config Default configuration for all skills from this server.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabled, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabled]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabled.new(**args)
          when :disabled
            Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabled.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaManagedAgentsMCPSkills = Beta::BetaManagedAgentsMCPSkills
  end
end
