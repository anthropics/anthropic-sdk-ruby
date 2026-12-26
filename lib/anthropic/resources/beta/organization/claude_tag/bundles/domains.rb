# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            class Domains
              # Allow or block requests in the sessions that can use a Bundle. In an
              # Anthropic-hosted environment, this does not apply to Claude's fetch tool or to
              # API requests and Git operations on GitHub. A Bundle attached closer to the
              # channel can override a block. Allowing a named host covers only `GET`, `HEAD`,
              # and `OPTIONS` by default and stops other methods that only the environment
              # allowed. The request can be sent again after a timeout or a 5xx: it returns 409
              # if the Bundle Domain was stored.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainCreateParams}
              # for more details.
              #
              # @overload create(bundle_id, action:, match:, betas: nil, request_options: {})
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param action [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock] Body param: What happens to those requests.
              #
              # @param match [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchParam] Body param: The requests to cover.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::BetaCredentialHostRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainLimitExceededError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainAlreadyExistsError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainCreateParams
              def create(bundle_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainCreateParams.dump_request(
                    params,
                    :bundle_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_DOMAINS_CREATE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_created_id: "anthropic.organization.claude_tag.bundle.domain.id",
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/domains",
                  method: :post,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/domains", bundle_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Get one Bundle Domain.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainRetrieveParams}
              # for more details.
              #
              # @overload retrieve(domain_id, bundle_id:, betas: nil, request_options: {})
              #
              # @param domain_id [String] Path param: The Bundle Domain's identifier, starting with `apr_`.
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainRetrieveParams
              def retrieve(domain_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainRetrieveParams.dump_request(
                    params,
                    :domain_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_DOMAINS_RETRIEVE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.domain.id" => domain_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}",
                  method: :get,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/domains/%2$s", bundle_id, domain_id],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Change a Bundle Domain. It keeps its identifier. A field left out is unchanged,
              # also inside `match`. A change of `action` must also send `ports`, `methods`, and
              # `path_patterns`.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainUpdateParams}
              # for more details.
              #
              # @overload update(domain_id, bundle_id:, action: nil, match: nil, betas: nil, request_options: {})
              #
              # @param domain_id [String] Path param: The Bundle Domain's identifier, starting with `apr_`.
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param action [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock] Body param: What happens to those requests.
              #
              # @param match [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate] Body param: The requests to cover.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::BetaCredentialHostRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainLimitExceededError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainReadOnlyError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainAlreadyExistsError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainUpdateParams
              def update(domain_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainUpdateParams.dump_request(
                    params,
                    :domain_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_DOMAINS_UPDATE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.domain.id" => domain_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}",
                  method: :post,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/domains/%2$s", bundle_id, domain_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # List the hosts that a Bundle allows or blocks, newest first by `created_at`.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainListParams}
              # for more details.
              #
              # @overload list(bundle_id, limit: nil, page: nil, betas: nil, request_options: {})
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param limit [Integer] Query param: Number of items to return per page, between 1 and 100.
              #
              # @param page [String] Query param: Opaque cursor from a previous response's `next_page`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              #
              # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain>]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainListParams
              def list(bundle_id, params = {})
                query_params = [:limit, :page]
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainListParams.dump_request(
                    params,
                    :bundle_id
                  )
                query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_DOMAINS_LIST,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/domains",
                  span_query: %w[limit page],
                  method: :get,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/domains", bundle_id],
                  query: query,
                  headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                  page: Anthropic::Internal::PageCursor,
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Delete a Bundle Domain. Requests that it allowed or blocked are then decided by
              # what else covers them.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainDeleteParams}
              # for more details.
              #
              # @overload delete(domain_id, bundle_id:, betas: nil, request_options: {})
              #
              # @param domain_id [String] Path param: The Bundle Domain's identifier, starting with `apr_`.
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::Beta::Organization::BetaDomainReadOnlyError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleDomain]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainDeleteParams
              def delete(domain_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainDeleteParams.dump_request(
                    params,
                    :domain_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_DOMAINS_DELETE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.domain.id" => domain_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}",
                  method: :delete,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/domains/%2$s", bundle_id, domain_id],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleDomain,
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
