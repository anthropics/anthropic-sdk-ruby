# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockSessionThread < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this thread.
            sig { returns(String) }
            attr_accessor :id

            # Resolved agent definition for this thread. Snapshot of the agent at thread
            # creation time.
            sig do
              returns(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent
              )
            end
            attr_reader :agent

            sig do
              params(
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent::OrHash
              ).void
            end
            attr_writer :agent

            # When the thread was archived. Null if not archived.
            sig { returns(T.nilable(Time)) }
            attr_accessor :archived_at

            # When the thread was created.
            sig { returns(Time) }
            attr_accessor :created_at

            # Parent thread that spawned this thread. Null for the primary thread.
            sig { returns(T.nilable(String)) }
            attr_accessor :parent_thread_id

            # The session this thread belongs to.
            sig { returns(String) }
            attr_accessor :session_id

            # Timing statistics for this thread. Null until the thread first runs.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats
                )
              )
            end
            attr_reader :stats

            sig do
              params(
                stats:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats::OrHash
                  )
              ).void
            end
            attr_writer :stats

            # Current execution status of the thread.
            sig do
              returns(
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus::TaggedSymbol
              )
            end
            attr_accessor :status

            sig { returns(Symbol) }
            attr_accessor :type

            # When the thread was last updated.
            sig { returns(Time) }
            attr_accessor :updated_at

            # Cumulative token usage for this thread. Null until the thread first runs.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage
                )
              )
            end
            attr_reader :usage

            sig do
              params(
                usage:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage::OrHash
                  )
              ).void
            end
            attr_writer :usage

            # An execution thread within a `session` on Amazon Bedrock. Each session has one
            # primary thread plus zero or more child threads.
            sig do
              params(
                id: String,
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent::OrHash,
                archived_at: T.nilable(Time),
                created_at: Time,
                parent_thread_id: T.nilable(String),
                session_id: String,
                stats:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats::OrHash
                  ),
                status:
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus::OrSymbol,
                updated_at: Time,
                usage:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage::OrHash
                  ),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this thread.
              id:,
              # Resolved agent definition for this thread. Snapshot of the agent at thread
              # creation time.
              agent:,
              # When the thread was archived. Null if not archived.
              archived_at:,
              # When the thread was created.
              created_at:,
              # Parent thread that spawned this thread. Null for the primary thread.
              parent_thread_id:,
              # The session this thread belongs to.
              session_id:,
              # Timing statistics for this thread. Null until the thread first runs.
              stats:,
              # Current execution status of the thread.
              status:,
              # When the thread was last updated.
              updated_at:,
              # Cumulative token usage for this thread. Null until the thread first runs.
              usage:,
              type: :session_thread
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  agent:
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent,
                  archived_at: T.nilable(Time),
                  created_at: Time,
                  parent_thread_id: T.nilable(String),
                  session_id: String,
                  stats:
                    T.nilable(
                      Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats
                    ),
                  status:
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus::TaggedSymbol,
                  type: Symbol,
                  updated_at: Time,
                  usage:
                    T.nilable(
                      Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage
                    )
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
end
