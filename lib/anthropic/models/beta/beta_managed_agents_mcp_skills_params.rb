# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # Whether the agent can read an MCP server's skills.
      module BetaManagedAgentsMCPSkillsParams
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The agent can read this server's skills.
        variant :enabled, -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabledParams }

        # The agent cannot read this server's skills.
        variant :disabled, -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabledParams }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabledParams)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsParams::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams, nil] :default_config Default configuration for all skills from this server.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDisabledParams]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabledParams.new(**args)
          when :disabled
            Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabledParams.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaManagedAgentsMCPSkillsParams = Beta::BetaManagedAgentsMCPSkillsParams
  end
end
