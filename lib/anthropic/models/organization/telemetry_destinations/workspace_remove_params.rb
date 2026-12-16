# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module TelemetryDestinations
        # @see Anthropic::Resources::Organization::TelemetryDestinations::Workspaces#remove
        class WorkspaceRemoveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute destination_id
          #   ID of the destination (`tdst_...`).
          #
          #   @return [String]
          required :destination_id, String

          # @!attribute workspace_id
          #   ID of the workspace to remove (`wrkspc_...`).
          #
          #   @return [String]
          required :workspace_id, String

          # @!method initialize(destination_id:, workspace_id:, request_options: {})
          #   @param destination_id [String] ID of the destination (`tdst_...`).
          #
          #   @param workspace_id [String] ID of the workspace to remove (`wrkspc_...`).
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
