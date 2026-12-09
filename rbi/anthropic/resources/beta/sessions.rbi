# typed: strong

module Anthropic
  module Resources
    class Beta
      class Sessions
        sig { returns(Anthropic::Resources::Beta::Sessions::Events) }
        attr_reader :events

        sig { returns(Anthropic::Resources::Beta::Sessions::Resources) }
        attr_reader :resources

        sig { returns(Anthropic::Resources::Beta::Sessions::Threads) }
        attr_reader :threads

        # Create Session
        sig do
          params(
            agent:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentParams::OrHash,
                Anthropic::Beta::BetaManagedAgentsAgentWithOverridesParams::OrHash,
                String
              ),
            environment_id: String,
            async_tools:
              T.any(
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams::OrHash,
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams::OrHash
              ),
            budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash,
            initial_events:
              T::Array[
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams::OrHash
                )
              ],
            metadata: T::Hash[Symbol, String],
            resources:
              T::Array[
                T.any(
                  Anthropic::Beta::BetaManagedAgentsGitHubRepositoryResourceParams::OrHash,
                  Anthropic::Beta::BetaManagedAgentsFileResourceParams::OrHash,
                  Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam::OrHash
                )
              ],
            title: T.nilable(String),
            vault_ids: T::Array[String],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsSession)
        end
        def create(
          # Body param: Agent identifier. Accepts the `agent` ID string, which pins the
          # latest version for the session, or an `agent` object with both id and version
          # specified.
          agent:,
          # Body param: ID of the `environment` defining the container configuration for
          # this session.
          environment_id:,
          # Body param: Whether the agent can keep working and respond to messages while its
          # tool calls run. Defaults to disabled. Supported on select models; with
          # `enabled`, session creation fails with an error if the model does not support
          # async tools.
          async_tools: nil,
          # Body param: Enforced spend ceiling for the session. Omit to create an uncapped
          # session. Every model the session can run — the agent's model and each callable
          # agent's model — must have a public list price, or the request is rejected with
          # reason `model_not_budgetable`.
          budget: nil,
          # Body param: Initial events to send to the `session` at creation, processed in
          # order. Supports `user.message` and `user.define_outcome` events. Maximum 50
          # events.
          initial_events: nil,
          # Body param: Arbitrary key-value metadata attached to the session. Maximum 16
          # pairs, keys up to 64 chars, values up to 512 chars.
          metadata: nil,
          # Body param: Resources (e.g. repositories, files) to mount into the session's
          # container.
          resources: nil,
          # Body param: Human-readable session title.
          title: nil,
          # Body param: Vault IDs for stored credentials the agent can use during the
          # session.
          vault_ids: nil,
          # Header param: This endpoint is in beta: requests must send
          # `managed-agents-2026-04-01` in this header.
          betas: nil,
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Get Session
        sig do
          params(
            session_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsSession)
        end
        def retrieve(
          session_id,
          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Update Session
        sig do
          params(
            session_id: String,
            agent: Anthropic::Beta::BetaManagedAgentsSessionAgentUpdate::OrHash,
            budget:
              T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash),
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            title: T.nilable(String),
            vault_ids: T::Array[String],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsSession)
        end
        def update(
          # Path param
          session_id,
          # Body param: Agent configuration update. Only `tools` and `mcp_servers` are
          # updatable mid-session. Only valid for sessions created from an agent or
          # deployment reference. The session must not be running.
          agent: nil,
          # Body param: Enforced spend ceiling for the session. Set an object to replace the
          # budget of a session that was created with one, or `null` to remove it; omit to
          # preserve. A budget cannot be added to a session created without one (rejected
          # with reason `budget_create_only`), and a removed budget cannot be re-added.
          # Allowed in any non-terminated status. Lowering `max_list_cost` to at or below
          # the session's consumed list cost is rejected with reason `budget_not_raised`,
          # and every model the session can run must have a public list price or the request
          # is rejected with reason `model_not_budgetable`.
          budget: nil,
          # Body param: Metadata patch. Set a key to a string to upsert it, or to null to
          # delete it. Omit the field to preserve.
          metadata: nil,
          # Body param: Human-readable session title.
          title: nil,
          # Body param: Vault IDs (`vlt_*`) to attach to the session. Not yet supported;
          # requests setting this field are rejected. Reserved for future use.
          vault_ids: nil,
          # Header param: This endpoint is in beta: requests must send
          # `managed-agents-2026-04-01` in this header.
          betas: nil,
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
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
            deployment_id: String,
            include_archived: T::Boolean,
            limit: Integer,
            memory_store_id: String,
            order: Anthropic::Beta::SessionListParams::Order::OrSymbol,
            page: String,
            statuses:
              T::Array[Anthropic::Beta::SessionListParams::Status::OrSymbol],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(
            Anthropic::Internal::BidirectionalPageCursor[
              Anthropic::Beta::BetaManagedAgentsSession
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
          # Query param: Filter sessions created by this deployment ID.
          deployment_id: nil,
          # Query param: When true, includes archived sessions. Default: false (exclude
          # archived).
          include_archived: nil,
          # Query param: Maximum number of results to return.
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
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Delete Session
        sig do
          params(
            session_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeletedSession)
        end
        def delete(
          session_id,
          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Archive Session
        sig do
          params(
            session_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsSession)
        end
        def archive(
          session_id,
          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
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
