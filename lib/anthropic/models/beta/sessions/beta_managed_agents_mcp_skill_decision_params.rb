# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        # Allows or denies the agent's request to read an MCP skill when that request
        # needs confirmation.
        module BetaManagedAgentsMCPSkillDecisionParams
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # Allows the read.
          variant :allow, -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams }

          # Denies the read. The agent receives an error result instead.
          variant :deny, -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams }

          module Type
            extend Anthropic::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams} for
          # more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String, nil] :message Optional text that tells the agent why the read was denied.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams]
          def self.new(type:, **args)
            case type.to_sym
            when :allow
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams.new(**args)
            when :deny
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
