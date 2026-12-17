# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        # The client's decision to allow or deny the agent's request to read an MCP skill.
        module BetaManagedAgentsMCPSkillDecision
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # The client allowed the agent to read the MCP skill.
          variant :allow, -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow }

          # The client denied the agent's request to read the MCP skill.
          variant :deny, -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny }

          module Type
            extend Anthropic::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String, nil] :message Why the read was denied. Null if no message was sent.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny]
          def self.new(type:, **args)
            case type.to_sym
            when :allow
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow.new(**args)
            when :deny
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
