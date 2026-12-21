# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        sig { returns(Anthropic::Resources::Beta::Organization::APIKeys) }
        attr_reader :api_keys

        sig { returns(Anthropic::Resources::Beta::Organization::ExternalKeys) }
        attr_reader :external_keys

        sig { returns(Anthropic::Resources::Beta::Organization::Federation) }
        attr_reader :federation

        sig { returns(Anthropic::Resources::Beta::Organization::Invites) }
        attr_reader :invites

        sig do
          returns(Anthropic::Resources::Beta::Organization::ServiceAccounts)
        end
        attr_reader :service_accounts

        sig do
          returns(Anthropic::Resources::Beta::Organization::ExternalStorage)
        end
        attr_reader :external_storage

        sig { returns(Anthropic::Resources::Beta::Organization::Providers) }
        attr_reader :providers

        sig { returns(Anthropic::Resources::Beta::Organization::Users) }
        attr_reader :users

        sig { returns(Anthropic::Resources::Beta::Organization::Workspaces) }
        attr_reader :workspaces

        sig { returns(Anthropic::Resources::Beta::Organization::RateLimits) }
        attr_reader :rate_limits

        sig do
          returns(Anthropic::Resources::Beta::Organization::ComplianceSettings)
        end
        attr_reader :compliance_settings

        sig { returns(Anthropic::Resources::Beta::Organization::IPAllowlist) }
        attr_reader :ip_allowlist

        sig { returns(Anthropic::Resources::Beta::Organization::Analytics) }
        attr_reader :analytics

        sig { returns(Anthropic::Resources::Beta::Organization::SpendLimits) }
        attr_reader :spend_limits

        sig { returns(Anthropic::Resources::Beta::Organization::RBACGroups) }
        attr_reader :rbac_groups

        sig { returns(Anthropic::Resources::Beta::Organization::RBACRoles) }
        attr_reader :rbac_roles

        sig { returns(Anthropic::Resources::Beta::Organization::Plugins) }
        attr_reader :plugins

        sig do
          returns(Anthropic::Resources::Beta::Organization::PluginMarketplaces)
        end
        attr_reader :plugin_marketplaces

        sig { returns(Anthropic::Resources::Beta::Organization::Academy) }
        attr_reader :academy

        sig { returns(Anthropic::Resources::Beta::Organization::Connectors) }
        attr_reader :connectors

        sig do
          returns(Anthropic::Resources::Beta::Organization::ConnectorRequests)
        end
        attr_reader :connector_requests

        sig do
          returns(
            Anthropic::Resources::Beta::Organization::ConnectorRequestBlocks
          )
        end
        attr_reader :connector_request_blocks

        sig do
          returns(
            Anthropic::Resources::Beta::Organization::TelemetryDestinations
          )
        end
        attr_reader :telemetry_destinations

        sig { returns(Anthropic::Resources::Beta::Organization::Webhooks) }
        attr_reader :webhooks

        sig { returns(Anthropic::Resources::Beta::Organization::Apps) }
        attr_reader :apps

        sig { returns(Anthropic::Resources::Beta::Organization::ClaudeCode) }
        attr_reader :claude_code

        sig { returns(Anthropic::Resources::Beta::Organization::ClaudeTag) }
        attr_reader :claude_tag

        # Retrieve information about the organization associated with the authenticated
        # API key.
        sig do
          params(request_options: Anthropic::RequestOptions::OrHash).returns(
            Anthropic::Beta::BetaOrganization
          )
        end
        def retrieve(request_options: {})
        end

        # @api private
        sig { params(client: Anthropic::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
