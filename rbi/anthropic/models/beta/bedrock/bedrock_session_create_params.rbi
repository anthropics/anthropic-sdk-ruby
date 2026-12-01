# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockSessionCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockSessionCreateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Agent identifier. Accepts the `agent` ID string, which pins the latest version
          # for the session, or an `agent` object with both id and version specified.
          sig do
            returns(
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentParams,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams,
                String
              )
            )
          end
          attr_accessor :agent

          # ARN of the sandbox where the session's built-in tools run. Up to 2048 printable
          # ASCII characters, with no space and no `#`.
          sig { returns(String) }
          attr_accessor :environment_id

          # Enforced spend ceiling for the session. Omit to create an uncapped session.
          # Every model the session can run (the agent's model and the model of each agent
          # in its `multiagent` roster) must have a list price, or the request fails with a
          # 400 error. If the service does not support this field, the request fails with a
          # 400 error that says `budget` is an unknown field, and the session is not
          # created. A retry does not help. A session created without this field has no
          # spend ceiling, so send the request again without it only if you accept that.
          sig do
            returns(T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit))
          end
          attr_reader :budget

          sig do
            params(
              budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
            ).void
          end
          attr_writer :budget

          # The IAM role that the session runs as, in your account, as an object:
          # `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is not the execution role
          # of the sandbox that `environment_id` names. `role_arn` is the older name for
          # this field. New code uses this field. A request with both fails with a 400
          # error. If the agent has a list of allowed roles, which no response shows, the
          # role must be in that list, also when the session takes the agent's role, or the
          # request fails with a 400 error. If that happens, use a new agent, which has no
          # list.
          #
          # If you sign in as an IAM role, name the role here. If you leave out this field
          # and `role_arn`, Amazon Bedrock can add a role, the session can take the agent's
          # `execution_identity`, or the request can fail with a 400 error. To be sure of
          # the role, name it.
          #
          # If you signed in through an identity provider (`person_actor`), you cannot name
          # a role: a request that holds this field or `role_arn` fails. Amazon Bedrock can
          # also refuse every agent operation, such as create agent and list agents. Leave
          # out this field and `role_arn`, and send in `agent` only the ID of an agent that
          # has an `execution_identity`. Only a caller that signs in as an IAM role can
          # create that agent and give you its ID. The session runs as the agent's role. A
          # create-session request on an agent with no role fails with a 400 error.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams
              )
            )
          end
          attr_reader :execution_identity

          sig do
            params(
              execution_identity:
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams::OrHash
            ).void
          end
          attr_writer :execution_identity

          # Initial events to send to the `session` at creation, processed in order.
          # Supports only `user.message` events. Maximum 50 events. Null is treated as
          # absent.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams
                ]
              )
            )
          end
          attr_accessor :initial_events

          # Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up
          # to 64 chars, values up to 512 chars.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :metadata

          sig { params(metadata: T::Hash[Symbol, String]).void }
          attr_writer :metadata

          # Resources for the session's sandbox. Maximum 8 `memory_store` entries, and 20 of
          # the other types together. Null is treated as absent.
          sig do
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams
                  )
                ]
              )
            )
          end
          attr_accessor :resources

          # IAM role the session runs as, in your account. Up to 2048 characters. This is
          # the older name for `execution_identity`, and every rule in that field's text
          # applies to it. A request with both fields fails with a 400 error. An empty
          # string does not leave this field out: the request fails with a 400 error.
          sig { returns(T.nilable(String)) }
          attr_reader :role_arn

          sig { params(role_arn: String).void }
          attr_writer :role_arn

          # Human-readable session title.
          sig { returns(T.nilable(String)) }
          attr_accessor :title

          # Absolute path in the sandbox where the session's built-in tools start. Up to
          # 1024 printable ASCII characters, with no ".." segment. Defaults to
          # `/mnt/workspace`, which null and an empty string also select.
          sig { returns(T.nilable(String)) }
          attr_accessor :working_directory

          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              agent:
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAgentParams::OrHash,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams::OrHash,
                  String
                ),
              environment_id: String,
              budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash,
              execution_identity:
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams::OrHash,
              initial_events:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams::OrHash
                  ]
                ),
              metadata: T::Hash[Symbol, String],
              resources:
                T.nilable(
                  T::Array[
                    T.any(
                      Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams::OrHash
                    )
                  ]
                ),
              role_arn: String,
              title: T.nilable(String),
              working_directory: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Agent identifier. Accepts the `agent` ID string, which pins the latest version
            # for the session, or an `agent` object with both id and version specified.
            agent:,
            # ARN of the sandbox where the session's built-in tools run. Up to 2048 printable
            # ASCII characters, with no space and no `#`.
            environment_id:,
            # Enforced spend ceiling for the session. Omit to create an uncapped session.
            # Every model the session can run (the agent's model and the model of each agent
            # in its `multiagent` roster) must have a list price, or the request fails with a
            # 400 error. If the service does not support this field, the request fails with a
            # 400 error that says `budget` is an unknown field, and the session is not
            # created. A retry does not help. A session created without this field has no
            # spend ceiling, so send the request again without it only if you accept that.
            budget: nil,
            # The IAM role that the session runs as, in your account, as an object:
            # `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is not the execution role
            # of the sandbox that `environment_id` names. `role_arn` is the older name for
            # this field. New code uses this field. A request with both fails with a 400
            # error. If the agent has a list of allowed roles, which no response shows, the
            # role must be in that list, also when the session takes the agent's role, or the
            # request fails with a 400 error. If that happens, use a new agent, which has no
            # list.
            #
            # If you sign in as an IAM role, name the role here. If you leave out this field
            # and `role_arn`, Amazon Bedrock can add a role, the session can take the agent's
            # `execution_identity`, or the request can fail with a 400 error. To be sure of
            # the role, name it.
            #
            # If you signed in through an identity provider (`person_actor`), you cannot name
            # a role: a request that holds this field or `role_arn` fails. Amazon Bedrock can
            # also refuse every agent operation, such as create agent and list agents. Leave
            # out this field and `role_arn`, and send in `agent` only the ID of an agent that
            # has an `execution_identity`. Only a caller that signs in as an IAM role can
            # create that agent and give you its ID. The session runs as the agent's role. A
            # create-session request on an agent with no role fails with a 400 error.
            execution_identity: nil,
            # Initial events to send to the `session` at creation, processed in order.
            # Supports only `user.message` events. Maximum 50 events. Null is treated as
            # absent.
            initial_events: nil,
            # Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up
            # to 64 chars, values up to 512 chars.
            metadata: nil,
            # Resources for the session's sandbox. Maximum 8 `memory_store` entries, and 20 of
            # the other types together. Null is treated as absent.
            resources: nil,
            # IAM role the session runs as, in your account. Up to 2048 characters. This is
            # the older name for `execution_identity`, and every rule in that field's text
            # applies to it. A request with both fields fails with a 400 error. An empty
            # string does not leave this field out: the request fails with a 400 error.
            role_arn: nil,
            # Human-readable session title.
            title: nil,
            # Absolute path in the sandbox where the session's built-in tools start. Up to
            # 1024 printable ASCII characters, with no ".." segment. Defaults to
            # `/mnt/workspace`, which null and an empty string also select.
            working_directory: nil,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                agent:
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAgentParams,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams,
                    String
                  ),
                environment_id: String,
                budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit,
                execution_identity:
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams,
                initial_events:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams
                    ]
                  ),
                metadata: T::Hash[Symbol, String],
                resources:
                  T.nilable(
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam,
                        Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams,
                        Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams,
                        Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams
                      )
                    ]
                  ),
                role_arn: String,
                title: T.nilable(String),
                working_directory: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Agent identifier. Accepts the `agent` ID string, which pins the latest version
          # for the session, or an `agent` object with both id and version specified.
          module Agent
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAgentParams,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams,
                  String
                )
              end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionCreateParams::Agent::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end
      end
    end
  end
end
