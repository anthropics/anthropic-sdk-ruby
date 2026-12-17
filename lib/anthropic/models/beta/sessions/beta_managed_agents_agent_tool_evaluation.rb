# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        # Names the resolved permission_policy that produced evaluated_permission, and
        # under auto carries the judgement. Open union: clients must tolerate unknown
        # variants.
        module BetaManagedAgentsAgentToolEvaluation
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".
          variant :always_allow,
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow }

          # The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".
          variant :always_ask, -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk }

          # The resolved permission_policy was auto: the server judged this invocation individually.
          variant :auto, -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto }

          # The client already approved this version of the MCP skill in this session. The agent can read the skill, and evaluated_permission is "allow".
          variant :previously_confirmed,
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed }

          # This version of the MCP skill has no current approval in this session. The skill's permission_policy is ask_once, so evaluated_permission is "ask".
          variant :ask_once, -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce }

          module Type
            extend Anthropic::Internal::Type::Enum

            ALWAYS_ALLOW = :always_allow
            ALWAYS_ASK = :always_ask
            AUTO = :auto
            PREVIOUSLY_CONFIRMED = :previously_confirmed
            ASK_ONCE = :ask_once

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentAutoEvaluatedPermissionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentAutoEvaluatedPermissionAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentAutoEvaluatedPermissionDeny] :evaluated_permission The server's judgement for this invocation.
          #
          #   @option args [String] :confirmation_id The id of the `user.mcp_skill_confirmation` event that gave the approval.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce]
          def self.new(type:, **args)
            case type.to_sym
            when :always_allow
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow.new(**args)
            when :always_ask
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk.new(**args)
            when :auto
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto.new(**args)
            when :previously_confirmed
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed.new(**args)
            when :ask_once
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
