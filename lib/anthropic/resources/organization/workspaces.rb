# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class Workspaces
        # @return [Anthropic::Resources::Organization::Workspaces::RateLimits]
        attr_reader :rate_limits

        # @return [Anthropic::Resources::Organization::Workspaces::Members]
        attr_reader :members

        # @return [Anthropic::Resources::Organization::Workspaces::ServiceAccounts]
        attr_reader :service_accounts

        # Create Workspace
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::WorkspaceCreateParams} for more details.
        #
        # @overload create(name:, data_residency: nil, display_color: nil, external_key_id: nil, tags: nil, user_profile_id: nil, request_options: {})
        #
        # @param name [String] Name of the Workspace.
        #
        # @param data_residency [Anthropic::Models::Organization::DataResidencyCreateConfig, nil] Data residency configuration for the workspace. If omitted, defaults to
        #
        # @param display_color [String, nil] Hex color code representing the Workspace in the Anthropic Console.
        #
        # @param external_key_id [String, nil] ID of the customer-managed encryption key (CMEK) configuration to use for this
        #
        # @param tags [Hash{Symbol=>String}, nil] User-defined tags as string key-value pairs. Keys may not begin with `anthropic`
        #
        # @param user_profile_id [String, nil] ID of a user profile to attach to the Workspace. Every inference request through
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::Organization::ExternalKeyValidationFailedError]
        # @raise [Anthropic::Models::Organization::ExternalKeyValidationTimedOutError]
        # @raise [Anthropic::Models::Organization::KeyProfileMismatchError]
        # @raise [Anthropic::Models::UserProfileNotFoundError]
        # @raise [Anthropic::Models::Organization::WorkspacePolicyViolationError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        # @raise [Anthropic::Models::Organization::ExternalKeyChangedError]
        # @raise [Anthropic::Models::Organization::WorkspaceCreatedIncompleteError]
        #
        # @return [Anthropic::Models::Organization::Workspace]
        #
        # @see Anthropic::Models::Organization::WorkspaceCreateParams
        def create(params)
          parsed, options = Anthropic::Organization::WorkspaceCreateParams.dump_request(params)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_WORKSPACES_CREATE,
            span_created_id: "anthropic.organization.workspace.id",
            span_route: "/v1/organizations/workspaces",
            method: :post,
            path: "v1/organizations/workspaces",
            body: parsed,
            model: Anthropic::Organization::Workspace,
            options: options
          )
        end

        # Get Workspace
        #
        # @overload retrieve(workspace_id, request_options: {})
        #
        # @param workspace_id [String] ID of the Workspace.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::Workspace]
        #
        # @see Anthropic::Models::Organization::WorkspaceRetrieveParams
        def retrieve(workspace_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_WORKSPACES_RETRIEVE,
            span_attributes: {"anthropic.organization.workspace.id" => workspace_id},
            span_route: "/v1/organizations/workspaces/{workspace_id}",
            method: :get,
            path: ["v1/organizations/workspaces/%1$s", workspace_id],
            model: Anthropic::Organization::Workspace,
            options: params[:request_options]
          )
        end

        # Update Workspace
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::WorkspaceUpdateParams} for more details.
        #
        # @overload update(workspace_id, data_residency: nil, display_color: nil, external_key_id: nil, name: nil, tags: nil, user_profile_id: nil, request_options: {})
        #
        # @param workspace_id [String]
        #
        # @param data_residency [Anthropic::Models::Organization::DataResidencyUpdateConfig, nil] Data residency configuration for the workspace.
        #
        # @param display_color [String] Hex color code representing the Workspace in the Anthropic Console.
        #
        # @param external_key_id [String] ID of the customer-managed encryption key (CMEK) configuration to use for this
        #
        # @param name [String] Name of the Workspace.
        #
        # @param tags [Hash{Symbol=>String, nil}, nil] User-defined tags as string key-value pairs. Keys may not begin with `anthropic`
        #
        # @param user_profile_id [String] ID of a user profile to attach to the Workspace. Every inference request through
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::Organization::BAAConfirmationRequiredError]
        # @raise [Anthropic::Models::Organization::ExternalKeyValidationFailedError]
        # @raise [Anthropic::Models::Organization::ExternalKeyValidationTimedOutError]
        # @raise [Anthropic::Models::Organization::KeyProfileMismatchError]
        # @raise [Anthropic::Models::Organization::StorageProfileMismatchError]
        # @raise [Anthropic::Models::Organization::UserProfileClearedError]
        # @raise [Anthropic::Models::UserProfileNotFoundError]
        # @raise [Anthropic::Models::Organization::WorkspacePolicyViolationError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        # @raise [Anthropic::Models::Organization::ExternalKeyChangedError]
        # @raise [Anthropic::Models::ChangeOutcomeUnknownError]
        #
        # @return [Anthropic::Models::Organization::Workspace]
        #
        # @see Anthropic::Models::Organization::WorkspaceUpdateParams
        def update(workspace_id, params = {})
          parsed, options = Anthropic::Organization::WorkspaceUpdateParams.dump_request(params, :workspace_id)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_WORKSPACES_UPDATE,
            span_attributes: {"anthropic.organization.workspace.id" => workspace_id},
            span_route: "/v1/organizations/workspaces/{workspace_id}",
            method: :post,
            path: ["v1/organizations/workspaces/%1$s", workspace_id],
            body: parsed,
            model: Anthropic::Organization::Workspace,
            options: options
          )
        end

        # List Workspaces
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::WorkspaceListParams} for more details.
        #
        # @overload list(after_id: nil, before_id: nil, ids: nil, include_archived: nil, include_default: nil, limit: nil, user_profile_ids: nil, request_options: {})
        #
        # @param after_id [String] ID of the object to use as a cursor for pagination. When provided, returns the p
        #
        # @param before_id [String] ID of the object to use as a cursor for pagination. When provided, returns the p
        #
        # @param ids [Array<String>] Only the Workspaces with these IDs, at most 100. `include_archived` and
        #
        # @param include_archived [Boolean] Whether to include Workspaces that have been archived in the response
        #
        # @param include_default [Boolean] Whether to include the organization's default Workspace in the response
        #
        # @param limit [Integer] Number of items to return per page.
        #
        # @param user_profile_ids [Array<String>] Only the Workspaces with one of these user profiles (`uprof_...`) attached. At m
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::Page<Anthropic::Models::Organization::Workspace>]
        #
        # @see Anthropic::Models::Organization::WorkspaceListParams
        def list(params = {})
          parsed, options = Anthropic::Organization::WorkspaceListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_WORKSPACES_LIST,
            span_route: "/v1/organizations/workspaces",
            span_query: %w[after_id before_id ids include_archived include_default limit user_profile_ids],
            method: :get,
            path: "v1/organizations/workspaces",
            query: query,
            page: Anthropic::Internal::Page,
            model: Anthropic::Organization::Workspace,
            options: options
          )
        end

        # Archive Workspace
        #
        # @overload archive(workspace_id, request_options: {})
        #
        # @param workspace_id [String]
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        # @raise [Anthropic::Models::Organization::StorageAttachedDuringArchiveError]
        #
        # @return [Anthropic::Models::Organization::Workspace]
        #
        # @see Anthropic::Models::Organization::WorkspaceArchiveParams
        def archive(workspace_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_WORKSPACES_ARCHIVE,
            span_attributes: {"anthropic.organization.workspace.id" => workspace_id},
            span_route: "/v1/organizations/workspaces/{workspace_id}/archive",
            method: :post,
            path: ["v1/organizations/workspaces/%1$s/archive", workspace_id],
            model: Anthropic::Organization::Workspace,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @rate_limits = Anthropic::Resources::Organization::Workspaces::RateLimits.new(client: client)
          @members = Anthropic::Resources::Organization::Workspaces::Members.new(client: client)
          @service_accounts =
            Anthropic::Resources::Organization::Workspaces::ServiceAccounts.new(client: client)
        end
      end
    end
  end
end
