# typed: strong

module Anthropic
  module Resources
    class Beta
      class Deployments
        # Create Deployment
        sig do
          params(
            agent:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentParams::OrHash,
                String
              ),
            environment_id: String,
            initial_events:
              T::Array[
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash
                )
              ],
            name: String,
            async_tools:
              T.any(
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams::OrHash,
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams::OrHash
              ),
            budget:
              T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash),
            description: T.nilable(String),
            metadata: T::Hash[Symbol, String],
            resources:
              T::Array[
                T.any(
                  Anthropic::Beta::BetaManagedAgentsGitHubRepositoryResourceParams::OrHash,
                  Anthropic::Beta::BetaManagedAgentsFileResourceParams::OrHash,
                  Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam::OrHash
                )
              ],
            schedule:
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsScheduleParams::OrHash
              ),
            vault_ids: T::Array[String],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def create(
          # Body param: Agent to deploy. Accepts the `agent` ID string, which pins the
          # latest version, or an `agent` object with both id and version specified. The
          # agent must exist and not be archived.
          agent:,
          # Body param: ID of the `environment` defining the container configuration for
          # sessions created from this deployment.
          environment_id:,
          # Body param: Events to send to each session immediately after creation. At least
          # 1, maximum 50.
          initial_events:,
          # Body param: Human-readable name for the deployment.
          name:,
          # Body param: Whether the agent can keep working and respond to messages while its
          # tool calls run. Applies to each session created from this deployment. With
          # `enabled`, the request gets a 400 if a model that the agent can use does not
          # support async tools. Defaults to `{"type": "disabled"}`.
          async_tools: nil,
          # Body param: Enforced spend ceiling stamped onto each session created from this
          # deployment, copied at session-creation time. Omit to leave sessions uncapped.
          # The deployment agent's model must have a public list price, or the request is
          # rejected; a multiagent roster is re-validated in full when each fire copies the
          # cap, which fails closed the same way.
          budget: nil,
          # Body param: Description of what the deployment does.
          description: nil,
          # Body param: Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars,
          # values up to 512 chars.
          metadata: nil,
          # Body param: Resources (e.g. repositories, files) to mount into each session's
          # container. Maximum 500.
          resources: nil,
          # Body param: Optional recurring cron schedule. When present, the deployment fires
          # automatically. Both expression and timezone are required when schedule is set.
          schedule: nil,
          # Body param: Vault IDs for stored credentials the agent can use during sessions
          # created from this deployment. Maximum 50.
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

        # Get Deployment
        sig do
          params(
            deployment_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def retrieve(
          # Unique identifier of the deployment.
          deployment_id,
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

        # Update Deployment
        sig do
          params(
            deployment_id: String,
            agent:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentParams::OrHash,
                String
              ),
            async_tools:
              T.any(
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams::OrHash,
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams::OrHash
              ),
            budget:
              T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash),
            description: T.nilable(String),
            environment_id: String,
            initial_events:
              T::Array[
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash
                )
              ],
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            name: String,
            resources:
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsGitHubRepositoryResourceParams::OrHash,
                    Anthropic::Beta::BetaManagedAgentsFileResourceParams::OrHash,
                    Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam::OrHash
                  )
                ]
              ),
            schedule:
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsScheduleParams::OrHash
              ),
            vault_ids: T.nilable(T::Array[String]),
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def update(
          # Path param: Unique identifier of the deployment to update.
          deployment_id,
          # Body param: Agent to deploy. Accepts the `agent` ID string, which re-pins to the
          # latest version, or an `agent` object with both id and version specified. Omit to
          # preserve. Cannot be cleared.
          agent: nil,
          # Body param: Whether the agent in future sessions can keep working and respond to
          # messages while its tool calls run. With `enabled`, the request gets a 400 if a
          # model that the agent can use does not support async tools. Omit to preserve;
          # cannot be null. Applies from the next run.
          async_tools: nil,
          # Body param: Spend ceiling for future sessions. Full replacement. Omit to
          # preserve; send null to clear (sessions created afterwards are uncapped). The
          # deployment agent's model must have a public list price, or the request is
          # rejected; a multiagent roster is re-validated in full when each fire copies the
          # cap, which fails closed the same way.
          budget: nil,
          # Body param: Description. Omit to preserve; send empty string or null to clear.
          description: nil,
          # Body param: ID of the `environment` where sessions run. Omit to preserve. Cannot
          # be cleared.
          environment_id: nil,
          # Body param: Initial events. Full replacement. Omit to preserve. Cannot be
          # cleared. At least 1, maximum 50.
          initial_events: nil,
          # Body param: Metadata patch. Set a key to a string to upsert it, or to null to
          # delete it. Omit the field to preserve. The stored bag is limited to 16 keys (up
          # to 64 chars each) with values up to 512 chars.
          metadata: nil,
          # Body param: Human-readable name. Must be non-empty. Omit to preserve. Cannot be
          # cleared.
          name: nil,
          # Body param: Session resources. Full replacement. Omit to preserve; send empty
          # array or null to clear. Maximum 500.
          resources: nil,
          # Body param: Cron schedule. Full replacement. Omit to preserve; send null to
          # clear (revert to manual-only).
          schedule: nil,
          # Body param: Vault IDs. Full replacement. Omit to preserve; send empty array or
          # null to clear. Maximum 50.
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

        # List Deployments
        sig do
          params(
            agent_id: String,
            created_at_gte: Time,
            created_at_lte: Time,
            include_archived: T::Boolean,
            limit: Integer,
            page: String,
            status:
              Anthropic::Beta::BetaManagedAgentsDeploymentStatus::OrSymbol,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(
            Anthropic::Internal::PageCursor[
              Anthropic::Beta::BetaManagedAgentsDeployment
            ]
          )
        end
        def list(
          # Query param: Filter by agent ID.
          agent_id: nil,
          # Query param: Return deployments created at or after this time (inclusive).
          created_at_gte: nil,
          # Query param: Return deployments created at or before this time (inclusive).
          created_at_lte: nil,
          # Query param: When true, includes archived deployments. Default: false (exclude
          # archived).
          include_archived: nil,
          # Query param: Maximum results per page. Default 20, maximum 100.
          limit: nil,
          # Query param: Opaque pagination cursor.
          page: nil,
          # Query param: Filter by status: `active` or `paused`. Omit for both. To include
          # archived deployments, use `include_archived` instead; the two cannot be
          # combined.
          status: nil,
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

        # Archive Deployment
        sig do
          params(
            deployment_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def archive(
          # Unique identifier of the deployment to archive.
          deployment_id,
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

        # Pause Deployment
        sig do
          params(
            deployment_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def pause(
          # Unique identifier of the deployment to pause.
          deployment_id,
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

        # Run Deployment Now
        sig do
          params(
            deployment_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeploymentRun)
        end
        def run(
          # Unique identifier of the deployment to run.
          deployment_id,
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

        # Unpause Deployment
        sig do
          params(
            deployment_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaManagedAgentsDeployment)
        end
        def unpause(
          # Unique identifier of the deployment to unpause.
          deployment_id,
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
