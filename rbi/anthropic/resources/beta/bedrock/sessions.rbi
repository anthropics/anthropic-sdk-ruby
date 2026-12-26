# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          sig do
            returns(
              Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents
            )
          end
          attr_reader :events

          sig do
            returns(
              Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads
            )
          end
          attr_reader :threads

          # Creates a session. In a session that has an `s3_mount` or `s3_object` resource,
          # a request with `initial_events` tries to start the sandbox and does not wait for
          # it: if the sandbox does not start, the session is still created. In such a
          # session, `session.error` events report a failed mount or copy, or a
          # `working_directory` that cannot be created, and can report other causes.
          # Messages the session accepted in `initial_events` are kept if the sandbox does
          # not start, so do not send them again. In a session with no S3 resource and no S3
          # skills folder, a request with `initial_events` can wait for the sandbox and fail
          # if it does not start.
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
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession)
          end
          def create(
            # Body param: Agent identifier. Accepts the `agent` ID string, which pins the
            # latest version for the session, or an `agent` object with both id and version
            # specified.
            agent:,
            # Body param: ARN of the sandbox where the session's built-in tools run. Up to
            # 2048 printable ASCII characters, with no space and no `#`.
            environment_id:,
            # Body param: Enforced spend ceiling for the session. Omit to create an uncapped
            # session. Every model the session can run (the agent's model and the model of
            # each agent in its `multiagent` roster) must have a list price, or the request
            # fails with a 400 error. If the service does not support this field, the request
            # fails with a 400 error that names `budget`, and the session is not created. A
            # retry does not help. A session created without this field has no spend ceiling,
            # so send the request again without it only if you accept that.
            budget: nil,
            # Body param: The IAM role that the session runs as, in your account, as an
            # object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is not the
            # execution role of the sandbox that `environment_id` names. `role_arn` is the
            # older name for this field. New code uses this field. A request with both fails
            # with a 400 error. If the agent has a list of allowed roles, which no response
            # shows, the role must be in that list, also when the session takes the agent's
            # role, or the request fails with a 400 error. If that happens, use a new agent,
            # which has no list.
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
            # Body param: Initial events to send to the `session` at creation, processed in
            # order. Supports only `user.message` events. Maximum 50 events. Null is treated
            # as absent.
            initial_events: nil,
            # Body param: Arbitrary key-value metadata attached to the session. Maximum 16
            # pairs, keys up to 64 chars, values up to 512 chars.
            metadata: nil,
            # Body param: Resources for the session's sandbox. Maximum 8 `memory_store`
            # entries, and 20 of the other types together. Null is treated as absent.
            resources: nil,
            # Body param: IAM role the session runs as, in your account. Up to 2048
            # characters. This is the older name for `execution_identity`, and every rule in
            # that field's text applies to it. A request with both fields fails with a 400
            # error. An empty string does not leave this field out: the request fails with a
            # 400 error.
            role_arn: nil,
            # Body param: Human-readable session title.
            title: nil,
            # Body param: Absolute path in the sandbox where the session's built-in tools
            # start. Up to 1024 printable ASCII characters, with no ".." segment. Defaults to
            # `/mnt/workspace`, which null and an empty string also select.
            working_directory: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Get Session
          sig do
            params(
              session_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession)
          end
          def retrieve(
            # Unique identifier of the session to retrieve.
            session_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # Update Session
          sig do
            params(
              session_id: String,
              agent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate::OrHash
                ),
              budget:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                ),
              metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
              title: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession)
          end
          def update(
            # Path param: Unique identifier of the session to update.
            session_id,
            # Body param: Agent configuration update. Only `tools` and `mcp_servers` are
            # updatable mid-session. The session must not be running. Null is treated as
            # absent.
            agent: nil,
            # Body param: Enforced spend ceiling for the session. Set an object to replace the
            # budget of a session that was created with one, or `null` to remove it; omit this
            # field to keep the budget. A budget cannot be added to a session created without
            # one, and a removed budget cannot be re-added. You can change the budget until
            # the session is terminated. An object fails with a 400 error if its
            # `max_list_cost` is at or below the session's consumed list cost, or if the
            # session has used a model that has no list price. `null` skips those two checks,
            # and changes nothing on a session that has no budget. A change restarts the work
            # that the budget stopped, with no new event from the client. In a session that
            # has an `s3_mount` or `s3_object` resource, restarting the work also starts the
            # sandbox if none is running. If the sandbox does not start, the update still
            # succeeds. In such a session, `session.error` events report a failed mount or
            # copy, or a `working_directory` that cannot be created, and can report other
            # causes. If the service does not support this field, the request fails with a 400
            # error that names `budget`, even with `null`, and nothing is saved. A retry does
            # not help. To make the other changes, send the request again without this field.
            # The session's budget then stays as it was.
            budget: nil,
            # Body param: Changes to the metadata. Set a key to a string to add or replace it,
            # or to null to delete it. Omit this field to keep the metadata as it is. Do not
            # set the whole field to null. It does not clear the metadata: the service either
            # ignores the null or fails the request with a 400 error and saves nothing. To
            # clear the metadata, set each key to null.
            metadata: nil,
            # Body param: Human-readable session title. Null leaves the title unchanged.
            title: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # List Sessions
          sig do
            params(
              agent_id: String,
              agent_version: Integer,
              created_at_gt: Time,
              created_at_gte: Time,
              created_at_lt: Time,
              created_at_lte: Time,
              created_by_me: T::Boolean,
              include_archived: T::Boolean,
              limit: Integer,
              memory_store_id: String,
              order:
                Anthropic::Beta::Bedrock::BedrockSessionListParams::Order::OrSymbol,
              page: String,
              statuses:
                T::Array[
                  Anthropic::Beta::Bedrock::BedrockSessionListParams::Status::OrSymbol
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::BidirectionalPageCursor[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem
              ]
            )
          end
          def list(
            # Query param: Filter sessions created with this agent ID.
            agent_id: nil,
            # Query param: Filter by agent version. Only applies when `agent_id` is also set.
            agent_version: nil,
            # Query param: Return sessions created after this time (exclusive).
            created_at_gt: nil,
            # Query param: Return sessions created at or after this time (inclusive).
            created_at_gte: nil,
            # Query param: Return sessions created before this time (exclusive).
            created_at_lt: nil,
            # Query param: Return sessions created at or before this time (inclusive).
            created_at_lte: nil,
            # Query param: When true, returns only sessions that the caller created. Default:
            # false.
            created_by_me: nil,
            # Query param: When true, includes archived sessions. Default: false (exclude
            # archived).
            include_archived: nil,
            # Query param: Maximum results per page. Default 100, maximum 100.
            limit: nil,
            # Query param: Filter sessions whose resources contain a `memory_store` with this
            # memory store ID.
            memory_store_id: nil,
            # Query param: Sort direction for results, ordered by `created_at`. Defaults to
            # `desc` (newest first).
            order: nil,
            # Query param: Opaque pagination cursor from a previous response.
            page: nil,
            # Query param: Filter by session status. Repeat the parameter to match any of
            # multiple statuses.
            statuses: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Delete Session
          sig do
            params(
              session_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::BetaManagedAgentsDeletedSession)
          end
          def delete(
            # Unique identifier of the session to delete.
            session_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # Archive Session
          sig do
            params(
              session_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession)
          end
          def archive(
            # Unique identifier of the session to archive.
            session_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
