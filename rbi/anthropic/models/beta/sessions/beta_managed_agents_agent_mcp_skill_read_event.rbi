# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentMCPSkillReadEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # The result of the permission check for this read. If the result is `ask`, the
          # agent will wait for a `user.mcp_skill_confirmation` event.
          sig do
            returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::TaggedSymbol
            )
          end
          attr_accessor :evaluated_permission

          # The permission policy or earlier confirmation that produced
          # `evaluated_permission`. Null when the read was denied before any policy applied.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation::Variants
              )
            )
          end
          attr_accessor :evaluation

          # Name of the MCP server providing the skill.
          sig { returns(String) }
          attr_accessor :mcp_server_name

          # Path of the file to read, relative to the directory that contains `SKILL.md`.
          # The file can be `SKILL.md` itself or a supporting file.
          sig { returns(String) }
          attr_accessor :path

          # Timestamp when this event was processed.
          sig { returns(Time) }
          attr_accessor :processed_at

          # The subagent's thread, when this event was cross-posted to the primary thread's
          # stream to ask for confirmation. Null on a thread's own events.
          sig { returns(T.nilable(String)) }
          attr_accessor :session_thread_id

          # Skill description provided by the MCP server. This field is null if the server
          # hasn't listed the skill.
          sig { returns(T.nilable(String)) }
          attr_accessor :skill_description

          # Skill name provided by the MCP server. Multiple skills can have the same name.
          # This field is null if the server hasn't listed the skill.
          sig { returns(T.nilable(String)) }
          attr_accessor :skill_name

          # URI of the skill's `SKILL.md`, which identifies the skill on its server.
          sig { returns(String) }
          attr_accessor :skill_uri

          # Opaque value that changes when any file in the skill changes. The agent will
          # only receive content from this version. This field is null if the version isn't
          # known yet, such as when the MCP server hasn't listed the skill.
          sig { returns(T.nilable(String)) }
          attr_accessor :skill_version

          sig { returns(Symbol) }
          attr_accessor :type

          # Event emitted when the agent asks to read one file of a skill from an MCP
          # server.
          sig do
            params(
              id: String,
              evaluated_permission:
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::OrSymbol,
              evaluation:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce::OrHash
                  )
                ),
              mcp_server_name: String,
              path: String,
              processed_at: Time,
              session_thread_id: T.nilable(String),
              skill_description: T.nilable(String),
              skill_name: T.nilable(String),
              skill_uri: String,
              skill_version: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # The result of the permission check for this read. If the result is `ask`, the
            # agent will wait for a `user.mcp_skill_confirmation` event.
            evaluated_permission:,
            # The permission policy or earlier confirmation that produced
            # `evaluated_permission`. Null when the read was denied before any policy applied.
            evaluation:,
            # Name of the MCP server providing the skill.
            mcp_server_name:,
            # Path of the file to read, relative to the directory that contains `SKILL.md`.
            # The file can be `SKILL.md` itself or a supporting file.
            path:,
            # Timestamp when this event was processed.
            processed_at:,
            # The subagent's thread, when this event was cross-posted to the primary thread's
            # stream to ask for confirmation. Null on a thread's own events.
            session_thread_id:,
            # Skill description provided by the MCP server. This field is null if the server
            # hasn't listed the skill.
            skill_description:,
            # Skill name provided by the MCP server. Multiple skills can have the same name.
            # This field is null if the server hasn't listed the skill.
            skill_name:,
            # URI of the skill's `SKILL.md`, which identifies the skill on its server.
            skill_uri:,
            # Opaque value that changes when any file in the skill changes. The agent will
            # only receive content from this version. This field is null if the version isn't
            # known yet, such as when the MCP server hasn't listed the skill.
            skill_version:,
            type: :"agent.mcp_skill_read"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                evaluated_permission:
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::TaggedSymbol,
                evaluation:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation::Variants
                  ),
                mcp_server_name: String,
                path: String,
                processed_at: Time,
                session_thread_id: T.nilable(String),
                skill_description: T.nilable(String),
                skill_name: T.nilable(String),
                skill_uri: String,
                skill_version: T.nilable(String),
                type: Symbol
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
