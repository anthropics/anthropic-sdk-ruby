# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions#create
        class BedrockSessionCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute agent
          #   Agent identifier. Accepts the `agent` ID string, which pins the latest version
          #   for the session, or an `agent` object with both id and version specified.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams, String]
          required :agent, union: -> { Anthropic::Beta::Bedrock::BedrockSessionCreateParams::Agent }

          # @!attribute environment_id
          #   ARN of the sandbox where the session's built-in tools run. Up to 2048 printable
          #   ASCII characters, with no space and no `#`.
          #
          #   @return [String]
          required :environment_id, String

          # @!attribute budget
          #   Enforced spend ceiling for the session. Omit to create an uncapped session.
          #   Every model the session can run (the agent's model and the model of each agent
          #   in its `multiagent` roster) must have a list price, or the request fails with a
          #   400 error. If the service does not support this field, the request fails with a
          #   400 error that says `budget` is an unknown field, and the session is not
          #   created. A retry does not help. A session created without this field has no
          #   spend ceiling, so send the request again without it only if you accept that.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
          optional :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }

          # @!attribute execution_identity
          #   The IAM role that the session runs as, in your account, as an object:
          #   `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is not the execution role
          #   of the sandbox that `environment_id` names. `role_arn` is the older name for
          #   this field. New code uses this field. A request with both fails with a 400
          #   error. If the agent has a list of allowed roles, which no response shows, the
          #   role must be in that list, also when the session takes the agent's role, or the
          #   request fails with a 400 error. If that happens, use a new agent, which has no
          #   list.
          #
          #   If you sign in as an IAM role, name the role here. If you leave out this field
          #   and `role_arn`, Amazon Bedrock can add a role, the session can take the agent's
          #   `execution_identity`, or the request can fail with a 400 error. To be sure of
          #   the role, name it.
          #
          #   If you signed in through an identity provider (`person_actor`), you cannot name
          #   a role: a request that holds this field or `role_arn` fails. Amazon Bedrock can
          #   also refuse every agent operation, such as create agent and list agents. Leave
          #   out this field and `role_arn`, and send in `agent` only the ID of an agent that
          #   has an `execution_identity`. Only a caller that signs in as an IAM role can
          #   create that agent and give you its ID. The session runs as the agent's role. A
          #   create-session request on an agent with no role fails with a 400 error.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams, nil]
          optional :execution_identity,
                   -> { Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams }

          # @!attribute initial_events
          #   Initial events to send to the `session` at creation, processed in order.
          #   Supports only `user.message` events. Maximum 50 events. Null is treated as
          #   absent.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams>, nil]
          optional :initial_events,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams
                     ]
                   },
                   nil?: true

          # @!attribute metadata
          #   Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up
          #   to 64 chars, values up to 512 chars.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute resources
          #   Resources for the session's sandbox. Maximum 8 `memory_store` entries, and 20 of
          #   the other types together. Null is treated as absent.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams>, nil]
          optional :resources,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams
                     ]
                   },
                   nil?: true

          # @!attribute role_arn
          #   IAM role the session runs as, in your account. Up to 2048 characters. This is
          #   the older name for `execution_identity`, and every rule in that field's text
          #   applies to it. A request with both fields fails with a 400 error. An empty
          #   string does not leave this field out: the request fails with a 400 error.
          #
          #   @return [String, nil]
          optional :role_arn, String

          # @!attribute title
          #   Human-readable session title.
          #
          #   @return [String, nil]
          optional :title, String, nil?: true

          # @!attribute working_directory
          #   Absolute path in the sandbox where the session's built-in tools start. Up to
          #   1024 printable ASCII characters, with no ".." segment. Defaults to
          #   `/mnt/workspace`, which null and an empty string also select.
          #
          #   @return [String, nil]
          optional :working_directory, String, nil?: true

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(agent:, environment_id:, budget: nil, execution_identity: nil, initial_events: nil, metadata: nil, resources: nil, role_arn: nil, title: nil, working_directory: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockSessionCreateParams} for more details.
          #
          #   @param agent [Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams, String] Agent identifier. Accepts the `agent` ID string, which pins the latest version f
          #
          #   @param environment_id [String] ARN of the sandbox where the session's built-in tools run. Up to 2048 printable
          #
          #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit] Enforced spend ceiling for the session. Omit to create an uncapped session. Ever
          #
          #   @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams] The IAM role that the session runs as, in your account, as an object:
          #
          #   @param initial_events [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams>, nil] Initial events to send to the `session` at creation, processed in order. Support
          #
          #   @param metadata [Hash{Symbol=>String}] Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up
          #
          #   @param resources [Array<Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams>, nil] Resources for the session's sandbox. Maximum 8 `memory_store` entries, and 20 of
          #
          #   @param role_arn [String] IAM role the session runs as, in your account. Up to 2048 characters. This is th
          #
          #   @param title [String, nil] Human-readable session title.
          #
          #   @param working_directory [String, nil] Absolute path in the sandbox where the session's built-in tools start. Up to 102
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

          # Agent identifier. Accepts the `agent` ID string, which pins the latest version
          # for the session, or an `agent` object with both id and version specified.
          module Agent
            extend Anthropic::Internal::Type::Union

            # Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version
            variant -> { Anthropic::Beta::BetaManagedAgentsAgentParams }

            # Reference to an `agent` plus optional configuration overrides. Each provided field replaces the agent's value for this session; the agent resource is unchanged.
            variant -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams }

            variant String

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams, String)]
          end
        end
      end
    end
  end
end
