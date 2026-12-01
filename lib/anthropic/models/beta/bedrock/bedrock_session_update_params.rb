# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions#update
        class BedrockSessionUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute session_id
          #   Unique identifier of the session to update.
          #
          #   @return [String]
          required :session_id, String

          # @!attribute agent
          #   Agent configuration update. Only `tools` and `mcp_servers` are updatable
          #   mid-session. The session must not be running. Null is treated as absent.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate, nil]
          optional :agent,
                   -> {
                     Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate
                   },
                   nil?: true

          # @!attribute budget
          #   Enforced spend ceiling for the session. Set an object to replace the budget of a
          #   session that was created with one, or `null` to remove it; omit this field to
          #   keep the budget. A budget cannot be added to a session created without one, and
          #   a removed budget cannot be re-added. You can change the budget until the session
          #   is terminated. An object fails with a 400 error if its `max_list_cost` is at or
          #   below the session's consumed list cost, or if the session has used a model that
          #   has no list price. `null` skips those two checks, and changes nothing on a
          #   session that has no budget. A change restarts the work that the budget stopped,
          #   with no new event from the client. In a session that has an `s3_mount` or
          #   `s3_object` resource, restarting the work also starts the sandbox if none is
          #   running. If the sandbox does not start, the update still succeeds. In such a
          #   session, `session.error` events report a failed mount or copy, or a
          #   `working_directory` that cannot be created, and can report other causes. If the
          #   service does not support this field, the request fails, even with `null`, with a
          #   400 error that says `budget` is an unknown field, and nothing is saved. A retry
          #   does not help. To make the other changes, send the request again without this
          #   field. The session's budget then stays as it was.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
          optional :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }, nil?: true

          # @!attribute metadata
          #   Changes to the metadata. Set a key to a string to add or replace it, or to null
          #   to delete it. Omit this field to keep the metadata as it is. Do not set the
          #   whole field to null. It does not clear the metadata: the service either ignores
          #   the null or fails the request with a 400 error and saves nothing. To clear the
          #   metadata, set each key to null.
          #
          #   @return [Hash{Symbol=>String, nil}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String, nil?: true], nil?: true

          # @!attribute title
          #   Human-readable session title.
          #
          #   @return [String, nil]
          optional :title, String, nil?: true

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(session_id:, agent: nil, budget: nil, metadata: nil, title: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockSessionUpdateParams} for more details.
          #
          #   @param session_id [String] Unique identifier of the session to update.
          #
          #   @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate, nil] Agent configuration update. Only `tools` and `mcp_servers` are updatable mid-ses
          #
          #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] Enforced spend ceiling for the session. Set an object to replace the budget of a
          #
          #   @param metadata [Hash{Symbol=>String, nil}, nil] Changes to the metadata. Set a key to a string to add or replace it, or to null
          #
          #   @param title [String, nil] Human-readable session title.
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
