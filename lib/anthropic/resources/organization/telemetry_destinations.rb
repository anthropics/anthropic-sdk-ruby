# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class TelemetryDestinations
        # @return [Anthropic::Resources::Organization::TelemetryDestinations::Workspaces]
        attr_reader :workspaces

        # Register an OpenTelemetry destination for the organization.
        #
        # The destination starts in state `enabled`. An organization can have at most 10
        # destinations, including disabled ones.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#add-a-destination)
        # to learn more about adding a destination.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationCreateParams} for more
        # details.
        #
        # @overload create(endpoint_url:, workspaces:, display_name: nil, headers: nil, traces: nil, request_options: {})
        #
        # @param endpoint_url [String] The base URL of your collector's OTLP/HTTP endpoint, for example…
        #
        # @param workspaces [Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams] Which of the organization's workspaces the destination covers.
        #
        # @param display_name [String, nil] Human-readable name for the destination. Optional. 1 to 255 characters.
        #
        # @param headers [Hash{Symbol=>String}] Request headers that the API sends with every delivery, typically your…
        #
        # @param traces [Anthropic::Models::Organization::TelemetryDestinationTracesParams, nil] The settings for the traces that the destination receives.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::TelemetryDestination]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationCreateParams
        def create(params)
          parsed, options = Anthropic::Organization::TelemetryDestinationCreateParams.dump_request(params)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_CREATE,
            span_created_id: "anthropic.organization.telemetry_destination.id",
            span_route: "/v1/organizations/telemetry_destinations",
            method: :post,
            path: "v1/organizations/telemetry_destinations",
            body: parsed,
            model: Anthropic::Organization::TelemetryDestination,
            options: options
          )
        end

        # Read a destination's configuration, state, and most recent delivery results.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
        # to learn how the API delivers spans and when it disables a destination.
        #
        # @overload retrieve(destination_id, request_options: {})
        #
        # @param destination_id [String] ID of the destination (`tdst_...`).
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::TelemetryDestination]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationRetrieveParams
        def retrieve(destination_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_RETRIEVE,
            span_attributes: {"anthropic.organization.telemetry_destination.id" => destination_id},
            span_route: "/v1/organizations/telemetry_destinations/{destination_id}",
            method: :get,
            path: ["v1/organizations/telemetry_destinations/%1$s", destination_id],
            model: Anthropic::Organization::TelemetryDestination,
            options: params[:request_options]
          )
        end

        # Change a telemetry destination's settings, its state, or which workspaces it
        # covers.
        #
        # Send at least one field. Omitted fields keep their stored values, except the
        # registered headers, which a change of the endpoint's hostname or port removes.
        # Only `display_name`, `traces`, `traces.endpoint_url`, `traces.content_mode`,
        # `traces.max_content_bytes`, and individual `headers` values accept `null`.
        #
        # If another request changes the destination while the update runs, the API
        # returns a 409 `conflict_error`. Read the destination again, then retry the
        # update.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
        # to learn more about changing a destination.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationUpdateParams} for more
        # details.
        #
        # @overload update(destination_id, display_name: nil, endpoint_url: nil, headers: nil, state: nil, traces: nil, workspaces: nil, request_options: {})
        #
        # @param destination_id [String] ID of the destination (`tdst_...`).
        #
        # @param display_name [String, nil] New human-readable name, 1 to 255 characters. Null clears it.
        #
        # @param endpoint_url [String] The new base URL of the destination's OTLP/HTTP endpoint.
        #
        # @param headers [Hash{Symbol=>String, nil}, nil] Headers to set or remove.
        #
        # @param state [Anthropic::Models::Organization::TelemetryDestinationStateEnabledParams, Anthropic::Models::Organization::TelemetryDestinationStateDisabledParams] Whether the destination receives deliveries after the update.
        #
        # @param traces [Anthropic::Models::Organization::TelemetryDestinationTracesParams, nil] The traces settings to change. Omitted settings keep their stored values.
        #
        # @param workspaces [Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams] The new workspace scope, in the same form as on create.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::TelemetryDestination]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationUpdateParams
        def update(destination_id, params = {})
          parsed, options =
            Anthropic::Organization::TelemetryDestinationUpdateParams.dump_request(params, :destination_id)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_UPDATE,
            span_attributes: {"anthropic.organization.telemetry_destination.id" => destination_id},
            span_route: "/v1/organizations/telemetry_destinations/{destination_id}",
            method: :post,
            path: ["v1/organizations/telemetry_destinations/%1$s", destination_id],
            body: parsed,
            model: Anthropic::Organization::TelemetryDestination,
            options: options
          )
        end

        # List the organization's destinations, newest first, optionally only those that
        # cover given workspaces.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api)
        # to learn more about destinations.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationListParams} for more
        # details.
        #
        # @overload list(limit: nil, page: nil, workspace_ids: nil, request_options: {})
        #
        # @param limit [Integer] Number of destinations to return per page, between 1 and 1,000. Defaults to 20.
        #
        # @param page [String] Opaque cursor from a previous response's `next_page`.
        #
        # @param workspace_ids [Array<String>] Return only the destinations that cover at least one of these workspaces…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::TelemetryDestination>]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationListParams
        def list(params = {})
          parsed, options = Anthropic::Organization::TelemetryDestinationListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_LIST,
            span_route: "/v1/organizations/telemetry_destinations",
            span_query: %w[limit page workspace_ids],
            method: :get,
            path: "v1/organizations/telemetry_destinations",
            query: query,
            page: Anthropic::Internal::PageCursor,
            model: Anthropic::Organization::TelemetryDestination,
            options: options
          )
        end

        # Delete a destination and its workspace list.
        #
        # The API stops sending spans to the destination. The spans of the workspaces it
        # covered still go to the other destinations that cover them. A deleted
        # destination can't be read, listed, or restored.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
        # to learn more about managing a destination.
        #
        # @overload delete(destination_id, request_options: {})
        #
        # @param destination_id [String] ID of the destination (`tdst_...`).
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::DeletedTelemetryDestination]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationDeleteParams
        def delete(destination_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_DELETE,
            span_attributes: {"anthropic.organization.telemetry_destination.id" => destination_id},
            span_route: "/v1/organizations/telemetry_destinations/{destination_id}",
            method: :delete,
            path: ["v1/organizations/telemetry_destinations/%1$s", destination_id],
            model: Anthropic::Organization::DeletedTelemetryDestination,
            options: params[:request_options]
          )
        end

        # Send one test span, named `anthropic.test`, to the destination with its
        # registered headers, once and without retries, and report the destination's
        # answer. The response is 200 whether or not the destination answered with a 2xx
        # status: its `result` has the type `success`, or the type `failure` and the
        # reason in `error`. The destination's configuration, `state` and
        # `delivery_health` do not change. A disabled destination can be tested too. Wait
        # 10 seconds between tests of one destination; a request that comes sooner may be
        # answered with status 429.
        #
        # @overload test_(destination_id, request_options: {})
        #
        # @param destination_id [String] ID of the destination to test (starts with `tdst_`).
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::TelemetryDestinationTestResponse]
        #
        # @see Anthropic::Models::Organization::TelemetryDestinationTestParams
        def test_(destination_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_TELEMETRY_DESTINATIONS_TEST,
            span_attributes: {"anthropic.organization.telemetry_destination.id" => destination_id},
            span_route: "/v1/organizations/telemetry_destinations/{destination_id}/test",
            method: :post,
            path: ["v1/organizations/telemetry_destinations/%1$s/test", destination_id],
            model: Anthropic::Organization::TelemetryDestinationTestResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @workspaces =
            Anthropic::Resources::Organization::TelemetryDestinations::Workspaces.new(client: client)
        end
      end
    end
  end
end
