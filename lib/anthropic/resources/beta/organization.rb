# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        # @return [Anthropic::Resources::Beta::Organization::APIKeys]
        attr_reader :api_keys

        # @return [Anthropic::Resources::Beta::Organization::ExternalKeys]
        attr_reader :external_keys

        # @return [Anthropic::Resources::Beta::Organization::Federation]
        attr_reader :federation

        # @return [Anthropic::Resources::Beta::Organization::Invites]
        attr_reader :invites

        # @return [Anthropic::Resources::Beta::Organization::ServiceAccounts]
        attr_reader :service_accounts

        # @return [Anthropic::Resources::Beta::Organization::ExternalStorage]
        attr_reader :external_storage

        # @return [Anthropic::Resources::Beta::Organization::Providers]
        attr_reader :providers

        # @return [Anthropic::Resources::Beta::Organization::Users]
        attr_reader :users

        # @return [Anthropic::Resources::Beta::Organization::Workspaces]
        attr_reader :workspaces

        # @return [Anthropic::Resources::Beta::Organization::RateLimits]
        attr_reader :rate_limits

        # @return [Anthropic::Resources::Beta::Organization::ComplianceSettings]
        attr_reader :compliance_settings

        # @return [Anthropic::Resources::Beta::Organization::IPAllowlist]
        attr_reader :ip_allowlist

        # @return [Anthropic::Resources::Beta::Organization::Analytics]
        attr_reader :analytics

        # @return [Anthropic::Resources::Beta::Organization::SpendLimits]
        attr_reader :spend_limits

        # @return [Anthropic::Resources::Beta::Organization::RBACGroups]
        attr_reader :rbac_groups

        # @return [Anthropic::Resources::Beta::Organization::RBACRoles]
        attr_reader :rbac_roles

        # @return [Anthropic::Resources::Beta::Organization::Plugins]
        attr_reader :plugins

        # @return [Anthropic::Resources::Beta::Organization::PluginMarketplaces]
        attr_reader :plugin_marketplaces

        # @return [Anthropic::Resources::Beta::Organization::Academy]
        attr_reader :academy

        # @return [Anthropic::Resources::Beta::Organization::Connectors]
        attr_reader :connectors

        # @return [Anthropic::Resources::Beta::Organization::ConnectorRequests]
        attr_reader :connector_requests

        # @return [Anthropic::Resources::Beta::Organization::ConnectorRequestBlocks]
        attr_reader :connector_request_blocks

        # @return [Anthropic::Resources::Beta::Organization::TelemetryDestinations]
        attr_reader :telemetry_destinations

        # @return [Anthropic::Resources::Beta::Organization::Webhooks]
        attr_reader :webhooks

        # @return [Anthropic::Resources::Beta::Organization::Apps]
        attr_reader :apps

        # @return [Anthropic::Resources::Beta::Organization::ClaudeCode]
        attr_reader :claude_code

        # @return [Anthropic::Resources::Beta::Organization::ClaudeTag]
        attr_reader :claude_tag

        # Retrieve information about the organization associated with the authenticated
        # API key.
        #
        # @overload retrieve(request_options: {})
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaOrganization]
        #
        # @see Anthropic::Models::Beta::OrganizationRetrieveParams
        def retrieve(params = {})
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_RETRIEVE,
            span_route: "/v1/organizations/me",
            method: :get,
            path: "v1/organizations/me",
            model: Anthropic::Beta::BetaOrganization,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @api_keys = Anthropic::Resources::Beta::Organization::APIKeys.new(client: client)
          @external_keys = Anthropic::Resources::Beta::Organization::ExternalKeys.new(client: client)
          @federation = Anthropic::Resources::Beta::Organization::Federation.new(client: client)
          @invites = Anthropic::Resources::Beta::Organization::Invites.new(client: client)
          @service_accounts = Anthropic::Resources::Beta::Organization::ServiceAccounts.new(client: client)
          @external_storage = Anthropic::Resources::Beta::Organization::ExternalStorage.new(client: client)
          @providers = Anthropic::Resources::Beta::Organization::Providers.new(client: client)
          @users = Anthropic::Resources::Beta::Organization::Users.new(client: client)
          @workspaces = Anthropic::Resources::Beta::Organization::Workspaces.new(client: client)
          @rate_limits = Anthropic::Resources::Beta::Organization::RateLimits.new(client: client)
          @compliance_settings =
            Anthropic::Resources::Beta::Organization::ComplianceSettings.new(client: client)
          @ip_allowlist = Anthropic::Resources::Beta::Organization::IPAllowlist.new(client: client)
          @analytics = Anthropic::Resources::Beta::Organization::Analytics.new(client: client)
          @spend_limits = Anthropic::Resources::Beta::Organization::SpendLimits.new(client: client)
          @rbac_groups = Anthropic::Resources::Beta::Organization::RBACGroups.new(client: client)
          @rbac_roles = Anthropic::Resources::Beta::Organization::RBACRoles.new(client: client)
          @plugins = Anthropic::Resources::Beta::Organization::Plugins.new(client: client)
          @plugin_marketplaces =
            Anthropic::Resources::Beta::Organization::PluginMarketplaces.new(client: client)
          @academy = Anthropic::Resources::Beta::Organization::Academy.new(client: client)
          @connectors = Anthropic::Resources::Beta::Organization::Connectors.new(client: client)
          @connector_requests =
            Anthropic::Resources::Beta::Organization::ConnectorRequests.new(client: client)
          @connector_request_blocks =
            Anthropic::Resources::Beta::Organization::ConnectorRequestBlocks.new(client: client)
          @telemetry_destinations =
            Anthropic::Resources::Beta::Organization::TelemetryDestinations.new(client: client)
          @webhooks = Anthropic::Resources::Beta::Organization::Webhooks.new(client: client)
          @apps = Anthropic::Resources::Beta::Organization::Apps.new(client: client)
          @claude_code = Anthropic::Resources::Beta::Organization::ClaudeCode.new(client: client)
          @claude_tag = Anthropic::Resources::Beta::Organization::ClaudeTag.new(client: client)
        end
      end
    end
  end
end
