# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            class Repositories
              # Get the GitHub repositories a Bundle grants Claude write access or read-only
              # access to, by their current names. Access to a personal account's repositories
              # and access that Claude's GitHub App cannot use now are not returned.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::RepositoryRetrieveParams}
              # for more details.
              #
              # @overload retrieve(bundle_id, betas: nil, request_options: {})
              #
              # @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::RepositoryRetrieveParams
              def retrieve(bundle_id, params = {})
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::RepositoryRetrieveParams.dump_request(
                    params,
                    :bundle_id
                  )
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_REPOSITORIES_RETRIEVE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/repositories",
                  method: :get,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/repositories", bundle_id],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Replace the GitHub repositories a Bundle grants Claude write access or read-only
              # access to. A list left out is unchanged, and null or an empty list clears it. To
              # move a repository from one list to the other, send both lists. An entry the list
              # does not hold must be available to the organization. Access that a read does not
              # return is left as it is, except that adding `owner/*` removes access to a
              # repository that Claude's GitHub App no longer reaches in that GitHub
              # organization. The later of two updates wins. Some Bundles are managed in
              # claude.ai, and an update of one returns 400.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::RepositoryUpdateParams}
              # for more details.
              #
              # @overload update(bundle_id, read_only_repositories: nil, repositories: nil, betas: nil, request_options: {})
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param read_only_repositories [Array<String>, nil] Body param: The whole list of repositories with read-only access.
              #
              # @param repositories [Array<String>, nil] Body param: The whole list, in the forms a read returns.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaRepositoryLimitExceededError]
              # @raise [Anthropic::Models::Beta::Organization::BetaRepositoryNotAvailableError]
              # @raise [Anthropic::Models::Beta::Organization::BetaRepositoryReadOnlyError]
              # @raise [Anthropic::Models::Beta::Organization::BetaRepositoryRenamedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaRepositoryWritableError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::RepositoryUpdateParams
              def update(bundle_id, params = {})
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::RepositoryUpdateParams.dump_request(
                    params,
                    :bundle_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_REPOSITORIES_UPDATE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/repositories",
                  method: :post,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/repositories", bundle_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories,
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
