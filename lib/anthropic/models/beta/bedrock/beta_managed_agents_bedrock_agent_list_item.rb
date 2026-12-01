# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents#list
        class BetaManagedAgentsBedrockAgentListItem < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the agent.
          #
          #   @return [String]
          required :id, String

          # @!attribute archived_at
          #   When the agent was archived. Null if not archived.
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute created_at
          #   When version 1 was created. The same on every version.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute model
          #   Model the agent uses. A list returns only the model's `id`.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel]
          required :model, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel }

          # @!attribute name
          #   Human-readable name of the agent.
          #
          #   @return [String]
          required :name, String

          # @!attribute resource_arn
          #   ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
          #   that was created without one.
          #
          #   @return [String, nil]
          required :resource_arn, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :agent]
          required :type, const: :agent

          # @!attribute updated_at
          #   When this version was written.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!attribute version
          #   The version of the agent that this item shows. In the list of agents, it is the
          #   agent's current version. In the list of an agent's versions, each item shows a
          #   different version. Starts at 1 and increments when an update changes the agent.
          #
          #   @return [Integer]
          required :version, Integer

          # @!method initialize(id:, archived_at:, created_at:, model:, name:, resource_arn:, updated_at:, version:, type: :agent)
          #   A Managed Agents `agent` on Amazon Bedrock, as a list returns it, with only
          #   these fields. To read the other fields, such as `system`, `tools` and
          #   `metadata`, retrieve the agent by its `id`, with `version` for a version that is
          #   not the current one.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem} for
          #   more details.
          #
          #   @param id [String] Unique identifier of the agent.
          #
          #   @param archived_at [Time, nil] When the agent was archived. Null if not archived.
          #
          #   @param created_at [Time] When version 1 was created. The same on every version.
          #
          #   @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel] Model the agent uses. A list returns only the model's `id`.
          #
          #   @param name [String] Human-readable name of the agent.
          #
          #   @param resource_arn [String, nil] ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
          #
          #   @param updated_at [Time] When this version was written.
          #
          #   @param version [Integer] The version of the agent that this item shows. In the list of agents, it is the
          #
          #   @param type [Symbol, :agent]
        end
      end
    end
  end
end
