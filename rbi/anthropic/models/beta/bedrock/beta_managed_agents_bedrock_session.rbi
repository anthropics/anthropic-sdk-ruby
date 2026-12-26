# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSession < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the session.
          sig { returns(String) }
          attr_accessor :id

          # The session's copy of its agent.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent
            )
          end
          attr_reader :agent

          sig do
            params(
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent::OrHash
            ).void
          end
          attr_writer :agent

          # When the session was archived. Null if not archived.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # The session's enforced spend ceiling, or null when no budget is set. The field
          # can also be absent: read that as no budget.
          sig do
            returns(T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit))
          end
          attr_reader :budget

          sig do
            params(
              budget:
                T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash)
            ).void
          end
          attr_writer :budget

          # When the session was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The caller that created the session. Null when no creator was recorded.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
              )
            )
          end
          attr_accessor :created_by

          # ARN of the sandbox where the session's built-in tools run.
          sig { returns(String) }
          attr_accessor :environment_id

          # Arbitrary key-value metadata.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :metadata

          # Per-outcome evaluation state. Amazon Bedrock does not support outcomes, so the
          # list is empty unless the session already holds one.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
              ]
            )
          end
          attr_accessor :outcome_evaluations

          # ARN of the session itself, not of an IAM role. It never changes. Null for a
          # session that was created without one.
          sig { returns(T.nilable(String)) }
          attr_accessor :resource_arn

          # Resources of the session's sandbox. They cannot be changed after the session is
          # created.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Variants
              ]
            )
          end
          attr_accessor :resources

          # Timing statistics for the session.
          sig { returns(Anthropic::Beta::BetaManagedAgentsSessionStats) }
          attr_reader :stats

          sig do
            params(
              stats: Anthropic::Beta::BetaManagedAgentsSessionStats::OrHash
            ).void
          end
          attr_writer :stats

          # Current status of the session.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Human-readable session title. Null until set.
          sig { returns(T.nilable(String)) }
          attr_accessor :title

          sig { returns(Symbol) }
          attr_accessor :type

          # When the session was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # Cumulative token usage for the session.
          sig { returns(Anthropic::Beta::BetaManagedAgentsSessionUsage) }
          attr_reader :usage

          sig do
            params(
              usage: Anthropic::Beta::BetaManagedAgentsSessionUsage::OrHash
            ).void
          end
          attr_writer :usage

          # Absolute path in the sandbox where the session's built-in tools start.
          sig { returns(String) }
          attr_accessor :working_directory

          # The IAM role that the session runs as, as an object:
          # `{"type": "aws_role", "role_arn": "<role ARN>"}`. The role is set when the
          # session is created and does not change. It is not the execution role of the
          # sandbox that `environment_id` names. This field is null only for a session that
          # was stored with no role, which no request can create.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity
              )
            )
          end
          attr_reader :execution_identity

          sig do
            params(
              execution_identity:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity::OrHash
                )
            ).void
          end
          attr_writer :execution_identity

          # A Managed Agents `session` on Amazon Bedrock.
          sig do
            params(
              id: String,
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent::OrHash,
              archived_at: T.nilable(Time),
              budget:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                ),
              created_at: Time,
              created_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                  )
                ),
              environment_id: String,
              metadata: T::Hash[Symbol, String],
              outcome_evaluations:
                T::Array[
                  Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource::OrHash
                ],
              resource_arn: T.nilable(String),
              resources:
                T::Array[
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResource::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResource::OrHash
                  )
                ],
              stats: Anthropic::Beta::BetaManagedAgentsSessionStats::OrHash,
              status:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::OrSymbol,
              title: T.nilable(String),
              updated_at: Time,
              usage: Anthropic::Beta::BetaManagedAgentsSessionUsage::OrHash,
              working_directory: String,
              execution_identity:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the session.
            id:,
            # The session's copy of its agent.
            agent:,
            # When the session was archived. Null if not archived.
            archived_at:,
            # The session's enforced spend ceiling, or null when no budget is set. The field
            # can also be absent: read that as no budget.
            budget:,
            # When the session was created.
            created_at:,
            # The caller that created the session. Null when no creator was recorded.
            created_by:,
            # ARN of the sandbox where the session's built-in tools run.
            environment_id:,
            # Arbitrary key-value metadata.
            metadata:,
            # Per-outcome evaluation state. Amazon Bedrock does not support outcomes, so the
            # list is empty unless the session already holds one.
            outcome_evaluations:,
            # ARN of the session itself, not of an IAM role. It never changes. Null for a
            # session that was created without one.
            resource_arn:,
            # Resources of the session's sandbox. They cannot be changed after the session is
            # created.
            resources:,
            # Timing statistics for the session.
            stats:,
            # Current status of the session.
            status:,
            # Human-readable session title. Null until set.
            title:,
            # When the session was last updated.
            updated_at:,
            # Cumulative token usage for the session.
            usage:,
            # Absolute path in the sandbox where the session's built-in tools start.
            working_directory:,
            # The IAM role that the session runs as, as an object:
            # `{"type": "aws_role", "role_arn": "<role ARN>"}`. The role is set when the
            # session is created and does not change. It is not the execution role of the
            # sandbox that `environment_id` names. This field is null only for a session that
            # was stored with no role, which no request can create.
            execution_identity: nil,
            type: :session
          )
          end

          sig do
            override.returns(
              {
                id: String,
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
                archived_at: T.nilable(Time),
                budget:
                  T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit),
                created_at: Time,
                created_by:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                  ),
                environment_id: String,
                metadata: T::Hash[Symbol, String],
                outcome_evaluations:
                  T::Array[
                    Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
                  ],
                resource_arn: T.nilable(String),
                resources:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Variants
                  ],
                stats: Anthropic::Beta::BetaManagedAgentsSessionStats,
                status:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol,
                title: T.nilable(String),
                type: Symbol,
                updated_at: Time,
                usage: Anthropic::Beta::BetaManagedAgentsSessionUsage,
                working_directory: String,
                execution_identity:
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity
                  )
              }
            )
          end
          def to_hash
          end

          # Current status of the session.
          module Status
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Transient error occurred, retrying automatically.
            RESCHEDULING =
              T.let(
                :rescheduling,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
              )

            # Agent is actively executing.
            RUNNING =
              T.let(
                :running,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
              )

            # Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
            IDLE =
              T.let(
                :idle,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
              )

            # Session has ended, either due to an error or completion.
            TERMINATED =
              T.let(
                :terminated,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
