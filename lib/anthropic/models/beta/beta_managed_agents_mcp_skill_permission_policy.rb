# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # Permission policy for reading a skill from an MCP server.
      module BetaManagedAgentsMCPSkillPermissionPolicy
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # Tool calls are automatically approved without user confirmation.
        variant :always_allow, -> { Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy }

        # The agent asks for confirmation once for each version of a skill in a session.
        variant :ask_once, -> { Anthropic::Beta::BetaManagedAgentsAskOncePolicy }

        # The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.
        variant :auto, -> { Anthropic::Beta::BetaManagedAgentsAutoPolicy }

        module Type
          extend Anthropic::Internal::Type::Enum

          ALWAYS_ALLOW = :always_allow
          ASK_ONCE = :ask_once
          AUTO = :auto

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy]
        def self.new(type:, **args)
          case type.to_sym
          when :always_allow
            Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy.new(**args)
          when :ask_once
            Anthropic::Beta::BetaManagedAgentsAskOncePolicy.new(**args)
          when :auto
            Anthropic::Beta::BetaManagedAgentsAutoPolicy.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaManagedAgentsMCPSkillPermissionPolicy = Beta::BetaManagedAgentsMCPSkillPermissionPolicy
  end
end
