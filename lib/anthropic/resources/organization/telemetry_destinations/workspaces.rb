# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class TelemetryDestinations
        class Workspaces
          # List the workspaces on a destination's workspace list, newest entry first.
          #
          # A destination whose `workspaces.type` is `all` doesn't have a list, so its page
          # is empty. The list includes archived workspaces.
          #
          # See the
          # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#choose-workspaces-for-a-destination)
          # to learn more about choosing the workspaces of a destination.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Organization::TelemetryDestinations::WorkspaceListParams}
          # for more details.
          #
          # @overload list(destination_id, limit: nil, page: nil, request_options: {})
          #
          # @param destination_id [String] ID of the destination (`tdst_...`).
          #
          # @param limit [Integer] Number of entries to return per page, between 1 and 1,000. Defaults to 20.
          #
          # @param page [String] Opaque cursor from a previous response's `next_page`.
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::TelemetryDestinations::TelemetryDestinationWorkspace>]
          #
          # @see Anthropic::Models::Organization::TelemetryDestinations::WorkspaceListParams
          def list(destination_id, params = {})
            parsed, options =
              Anthropic::Organization::TelemetryDestinations::WorkspaceListParams.dump_request(
                params,
                :destination_id
              )
            query = Anthropic::Internal::Util.encode_query_params(parsed)
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_WORKSPACES_LIST,
              span_attributes: {"anthropic.organization.telemetry_destination.id" => destination_id},
              span_route: "/v1/organizations/telemetry_destinations/{destination_id}/workspaces",
              span_query: %w[limit page],
              method: :get,
              path: ["v1/organizations/telemetry_destinations/%1$s/workspaces", destination_id],
              query: query,
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Organization::TelemetryDestinations::TelemetryDestinationWorkspace,
              options: options
            )
          end

          # Add one workspace to a destination's workspace list.
          #
          # Under `include` the workspace's spans start going to the destination. Under
          # `exclude` they stop. A list holds at most 1,000 workspaces.
          #
          # Adding a workspace that is already on the list changes nothing and returns the
          # existing entry. An archived workspace that isn't on the list yet can't be added.
          # A destination whose `workspaces.type` is `all` doesn't have a list, so the API
          # returns 400. To change which workspaces such a destination covers, update its
          # `workspaces`.
          #
          # See the
          # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#choose-workspaces-for-a-destination)
          # to learn more about choosing the workspaces of a destination.
          #
          # @overload add(workspace_id, destination_id:, request_options: {})
          #
          # @param workspace_id [String] ID of the workspace to add (`wrkspc_...`).
          #
          # @param destination_id [String] ID of the destination (`tdst_...`).
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Organization::TelemetryDestinations::TelemetryDestinationWorkspace]
          #
          # @see Anthropic::Models::Organization::TelemetryDestinations::WorkspaceAddParams
          def add(workspace_id, params)
            parsed, options =
              Anthropic::Organization::TelemetryDestinations::WorkspaceAddParams.dump_request(
                params,
                :workspace_id
              )
            destination_id =
              parsed.delete(:destination_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_WORKSPACES_ADD,
              span_attributes: {
                "anthropic.organization.telemetry_destination.id" => destination_id,
                "anthropic.organization.telemetry_destination.workspace.id" => workspace_id
              },
              span_route: "/v1/organizations/telemetry_destinations/{destination_id}/workspaces/{workspace_id}",
              method: :post,
              path: [
                "v1/organizations/telemetry_destinations/%1$s/workspaces/%2$s",
                destination_id,
                workspace_id
              ],
              model: Anthropic::Organization::TelemetryDestinations::TelemetryDestinationWorkspace,
              options: options
            )
          end

          # Remove one workspace from a destination's workspace list.
          #
          # Under `include` the workspace's spans stop going to the destination. Under
          # `exclude` they start. An archived workspace can be removed too.
          #
          # The API returns 404 when the workspace isn't on the list. A destination whose
          # `workspaces.type` is `all` doesn't have a list, so the API returns 400.
          #
          # See the
          # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#choose-workspaces-for-a-destination)
          # to learn more about choosing the workspaces of a destination.
          #
          # @overload remove(workspace_id, destination_id:, request_options: {})
          #
          # @param workspace_id [String] ID of the workspace to remove (`wrkspc_...`).
          #
          # @param destination_id [String] ID of the destination (`tdst_...`).
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Organization::TelemetryDestinations::DeletedTelemetryDestinationWorkspace]
          #
          # @see Anthropic::Models::Organization::TelemetryDestinations::WorkspaceRemoveParams
          def remove(workspace_id, params)
            parsed, options =
              Anthropic::Organization::TelemetryDestinations::WorkspaceRemoveParams.dump_request(
                params,
                :workspace_id
              )
            destination_id =
              parsed.delete(:destination_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_WORKSPACES_REMOVE,
              span_attributes: {
                "anthropic.organization.telemetry_destination.id" => destination_id,
                "anthropic.organization.telemetry_destination.workspace.id" => workspace_id
              },
              span_route: "/v1/organizations/telemetry_destinations/{destination_id}/workspaces/{workspace_id}",
              method: :delete,
              path: [
                "v1/organizations/telemetry_destinations/%1$s/workspaces/%2$s",
                destination_id,
                workspace_id
              ],
              model: Anthropic::Organization::TelemetryDestinations::DeletedTelemetryDestinationWorkspace,
              options: options
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
