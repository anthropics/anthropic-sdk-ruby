# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsSessionAgent < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute description
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute execution_identity
        #   Execution principal snapshotted from the agent at session creation. Always
        #   present; `{"type": "service_account"}` when runs carry no customer-named
        #   principal.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, Anthropic::Models::Beta::BetaManagedAgentsServiceAccountExecutionIdentity]
        required :execution_identity, union: -> { Anthropic::Beta::BetaManagedAgentsExecutionIdentity }

        # @!attribute mcp_servers
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsMCPServerURLDefinition>]
        required :mcp_servers,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
                   ]
                 }

        # @!attribute model
        #   Model identifier and configuration.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsModelConfig]
        required :model, -> { Anthropic::Beta::BetaManagedAgentsModelConfig }

        # @!attribute multiagent
        #   Resolved multiagent orchestration configuration. Null when the agent is
        #   single-threaded.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionMultiagentCoordinator, Anthropic::Models::Beta::BetaManagedAgentsSessionMultiagent20261001, nil]
        required :multiagent, union: -> { Anthropic::Beta::BetaManagedAgentsSessionMultiagent }, nil?: true

        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute skills
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAnthropicSkill, Anthropic::Models::Beta::BetaManagedAgentsCustomSkill>]
        required :skills,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     union: Anthropic::Beta::BetaManagedAgentsSessionAgent::Skill
                   ]
                 }

        # @!attribute system_
        #
        #   @return [String, nil]
        required :system_, String, api_name: :system, nil?: true

        # @!attribute tools
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool>]
        required :tools,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     union: Anthropic::Beta::BetaManagedAgentsSessionAgent::Tool
                   ]
                 }

        # @!attribute type
        #
        #   @return [Symbol, :agent]
        required :type, const: :agent

        # @!attribute version
        #
        #   @return [Integer]
        required :version, Integer

        # @!method initialize(id:, description:, execution_identity:, mcp_servers:, model:, multiagent:, name:, skills:, system_:, tools:, version:, type: :agent)
        #   Resolved `agent` definition for a `session`. Snapshot of the `agent` at
        #   `session` creation time.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaManagedAgentsSessionAgent} for more details.
        #
        #   @param id [String]
        #
        #   @param description [String, nil]
        #
        #   @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, Anthropic::Models::Beta::BetaManagedAgentsServiceAccountExecutionIdentity] Execution principal snapshotted from the agent at session creation. Always prese
        #
        #   @param mcp_servers [Array<Anthropic::Models::Beta::BetaManagedAgentsMCPServerURLDefinition>]
        #
        #   @param model [Anthropic::Models::Beta::BetaManagedAgentsModelConfig] Model identifier and configuration.
        #
        #   @param multiagent [Anthropic::Models::Beta::BetaManagedAgentsSessionMultiagentCoordinator, Anthropic::Models::Beta::BetaManagedAgentsSessionMultiagent20261001, nil] Resolved multiagent orchestration configuration. Null when the agent is single-t
        #
        #   @param name [String]
        #
        #   @param skills [Array<Anthropic::Models::Beta::BetaManagedAgentsAnthropicSkill, Anthropic::Models::Beta::BetaManagedAgentsCustomSkill>]
        #
        #   @param system_ [String, nil]
        #
        #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool>]
        #
        #   @param version [Integer]
        #
        #   @param type [Symbol, :agent]

        # Resolved skill as returned in API responses.
        module Skill
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A resolved Anthropic-managed skill.
          variant :anthropic, -> { Anthropic::Beta::BetaManagedAgentsAnthropicSkill }

          # A resolved user-created custom skill.
          variant :custom, -> { Anthropic::Beta::BetaManagedAgentsCustomSkill }

          module Type
            extend Anthropic::Internal::Type::Enum

            ANTHROPIC = :anthropic
            CUSTOM = :custom

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsAnthropicSkill, Anthropic::Models::Beta::BetaManagedAgentsCustomSkill)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSessionAgent::Skill::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :skill_id
          #
          #   @option args [String] :version
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::BetaManagedAgentsAnthropicSkill, Anthropic::Models::Beta::BetaManagedAgentsCustomSkill]
          def self.new(type:, **args)
            case type.to_sym
            when :anthropic
              Anthropic::Beta::BetaManagedAgentsAnthropicSkill.new(**args)
            when :custom
              Anthropic::Beta::BetaManagedAgentsCustomSkill.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end

        # Union type for tool configurations returned in API responses.
        module Tool
          extend Anthropic::Internal::Type::Union

          discriminator :type

          variant :agent_toolset_20260401, -> { Anthropic::Beta::BetaManagedAgentsAgentToolset20260401 }

          variant :mcp_toolset, -> { Anthropic::Beta::BetaManagedAgentsMCPToolset }

          # A custom tool as returned in API responses.
          variant :custom, -> { Anthropic::Beta::BetaManagedAgentsCustomTool }

          module Type
            extend Anthropic::Internal::Type::Enum

            AGENT_TOOLSET_20260401 = :agent_toolset_20260401
            MCP_TOOLSET = :mcp_toolset
            CUSTOM = :custom

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::BetaManagedAgentsSessionAgent::Tool} for more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSessionAgent::Tool::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [Array<Anthropic::Models::Beta::BetaManagedAgentsBashToolConfig, Anthropic::Models::Beta::BetaManagedAgentsEditToolConfig, Anthropic::Models::Beta::BetaManagedAgentsReadToolConfig, Anthropic::Models::Beta::BetaManagedAgentsWriteToolConfig, Anthropic::Models::Beta::BetaManagedAgentsGlobToolConfig, Anthropic::Models::Beta::BetaManagedAgentsGrepToolConfig, Anthropic::Models::Beta::BetaManagedAgentsWebFetchToolConfig, Anthropic::Models::Beta::BetaManagedAgentsWebSearchToolConfig>, Array<Anthropic::Models::Beta::BetaManagedAgentsMCPToolConfig>] :configs
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsAgentToolsetDefaultConfig, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetDefaultConfig] :default_config Resolved default configuration for agent tools.
          #
          #   @option args [String] :mcp_server_name
          #
          #   @option args [String] :description
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsCustomToolInputSchema] :input_schema JSON Schema for custom tool input parameters.
          #
          #   @option args [String] :name
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy] :permission_policy Permission policy for this tool. Can be absent when none was set, which means al
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool]
          def self.new(type:, **args)
            case type.to_sym
            when :agent_toolset_20260401
              Anthropic::Beta::BetaManagedAgentsAgentToolset20260401.new(**args)
            when :mcp_toolset
              Anthropic::Beta::BetaManagedAgentsMCPToolset.new(**args)
            when :custom
              Anthropic::Beta::BetaManagedAgentsCustomTool.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end

    BetaManagedAgentsSessionAgent = Beta::BetaManagedAgentsSessionAgent
  end
end
