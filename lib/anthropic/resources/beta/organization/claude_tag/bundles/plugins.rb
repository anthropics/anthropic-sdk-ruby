# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            class Plugins
              # Get the identifiers of the Plugins a Bundle holds.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::PluginRetrieveParams}
              # for more details.
              #
              # @overload retrieve(bundle_id, betas: nil, request_options: {})
              #
              # @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::PluginRetrieveParams
              def retrieve(bundle_id, params = {})
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::PluginRetrieveParams.dump_request(
                    params,
                    :bundle_id
                  )
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_PLUGINS_RETRIEVE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/plugins",
                  method: :get,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/plugins", bundle_id],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Replace the Plugins a Bundle holds. `plugin_ids` replaces the whole list, null
              # or an empty list clears it, and leaving it out changes nothing. Each Plugin the
              # update adds must be available to the organization; one the Bundle already holds
              # can always be kept. The later of two updates wins. Some Bundles are managed in
              # claude.ai, and an update of one returns 400.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::PluginUpdateParams}
              # for more details.
              #
              # @overload update(bundle_id, plugin_ids: nil, betas: nil, request_options: {})
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param plugin_ids [Array<String>, nil] Body param: The Plugins the Bundle is to hold, which replace the whole list. Eac
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaPluginLimitExceededError]
              # @raise [Anthropic::Models::Beta::Organization::BetaPluginNotAvailableError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::PluginUpdateParams
              def update(bundle_id, params = {})
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::PluginUpdateParams.dump_request(
                    params,
                    :bundle_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_PLUGINS_UPDATE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/plugins",
                  method: :post,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/plugins", bundle_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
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
  end
end
