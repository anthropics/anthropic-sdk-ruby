# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class APIKeys
        # Get API Key
        #
        # @overload retrieve(api_key_id, request_options: {})
        #
        # @param api_key_id [String] ID of the API key.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::APIKey]
        #
        # @see Anthropic::Models::Organization::APIKeyRetrieveParams
        def retrieve(api_key_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_API_KEYS_RETRIEVE,
            span_attributes: {"anthropic.organization.api_key.id" => api_key_id},
            span_route: "/v1/organizations/api_keys/{api_key_id}",
            method: :get,
            path: ["v1/organizations/api_keys/%1$s", api_key_id],
            model: Anthropic::Organization::APIKey,
            options: params[:request_options]
          )
        end

        # Update API Key
        #
        # @overload update(api_key_id, name: nil, status: nil, request_options: {})
        #
        # @param api_key_id [String] ID of the API key.
        #
        # @param name [String, nil] Name of the API key.
        #
        # @param status [Symbol, Anthropic::Models::Organization::APIKeyUpdateParams::Status, nil] Status of the API key.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::Organization::OrgAPIKeyLimitExceededError]
        # @raise [Anthropic::Models::Organization::WorkspaceAPIKeyLimitExceededError]
        # @raise [Anthropic::Models::APIKeyRequesterUnconfirmedError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::APIKey]
        #
        # @see Anthropic::Models::Organization::APIKeyUpdateParams
        def update(api_key_id, params = {})
          parsed, options = Anthropic::Organization::APIKeyUpdateParams.dump_request(params, :api_key_id)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_API_KEYS_UPDATE,
            span_attributes: {"anthropic.organization.api_key.id" => api_key_id},
            span_route: "/v1/organizations/api_keys/{api_key_id}",
            method: :post,
            path: ["v1/organizations/api_keys/%1$s", api_key_id],
            body: parsed,
            model: Anthropic::Organization::APIKey,
            options: options
          )
        end

        # List API Keys
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::APIKeyListParams} for more details.
        #
        # @overload list(after_id: nil, before_id: nil, created_by_user_id: nil, key_types: nil, limit: nil, principal_ids: nil, status: nil, workspace_id: nil, request_options: {})
        #
        # @param after_id [String] ID of the object to use as a cursor for pagination.
        #
        # @param before_id [String] ID of the object to use as a cursor for pagination.
        #
        # @param created_by_user_id [String, nil] Filter by the ID of the User who created the object.
        #
        # @param key_types [Array<Symbol, Anthropic::Models::Organization::APIKeyType>] Filter by type of API key. Admin API keys are listed only if you ask for them.
        #
        # @param limit [Integer] Number of items to return per page.
        #
        # @param principal_ids [Array<String>] Filter by the ID of the user or service account that the API key acts as.
        #
        # @param status [Symbol, Anthropic::Models::Organization::APIKeyListParams::Status, nil] Filter by API key status.
        #
        # @param workspace_id [String, nil] Filter by Workspace ID.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::Page<Anthropic::Models::Organization::APIKey>]
        #
        # @see Anthropic::Models::Organization::APIKeyListParams
        def list(params = {})
          parsed, options = Anthropic::Organization::APIKeyListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_API_KEYS_LIST,
            span_route: "/v1/organizations/api_keys",
            span_query: %w[
              after_id
              before_id
              created_by_user_id
              key_types
              limit
              principal_ids
              status
              workspace_id
            ],
            method: :get,
            path: "v1/organizations/api_keys",
            query: query,
            page: Anthropic::Internal::Page,
            model: Anthropic::Organization::APIKey,
            options: options
          )
        end

        # Only an Admin API key can be deleted. Archive any other API key instead.
        #
        # Requires an API key that acts as a user or service account.
        #
        # @overload delete(api_key_id, request_options: {})
        #
        # @param api_key_id [String] ID of the API key.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::DeletedAPIKey]
        #
        # @see Anthropic::Models::Organization::APIKeyDeleteParams
        def delete(api_key_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_API_KEYS_DELETE,
            span_attributes: {"anthropic.organization.api_key.id" => api_key_id},
            span_route: "/v1/organizations/api_keys/{api_key_id}",
            method: :delete,
            path: ["v1/organizations/api_keys/%1$s", api_key_id],
            model: Anthropic::Organization::DeletedAPIKey,
            options: params[:request_options]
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
