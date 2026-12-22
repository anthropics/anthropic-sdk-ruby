# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            class Credentials
              # Add a credential to a Bundle. Sessions that use the Bundle can then reach the
              # credential's hosts and paths with any HTTP method. Claude Tag adds the
              # credential to those requests. In an Anthropic-hosted environment, this does not
              # apply to Claude's fetch tool or to API requests and Git operations on GitHub.
              # The secret is not tried against the service, and no response returns it. The
              # request can be sent again after a timeout or a 5xx: it returns 409 if the
              # credential was stored.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialCreateParams}
              # for more details.
              #
              # @overload create(bundle_id, allowed_hosts:, auth:, display_name:, path_prefixes: nil, betas: nil, request_options: {})
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param allowed_hosts [Array<String>] Body param: The hosts to send the credential to. 1 to 100 entries.
              #
              # @param auth [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam] Body param: How the credential authenticates.
              #
              # @param display_name [String] Body param: A single-line name, up to 255 characters.
              #
              # @param path_prefixes [Array<String>, nil] Body param: The starts of the paths to send the credential to.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::BetaCredentialAuthRequiredError]
              # @raise [Anthropic::Models::BetaCredentialHostNotAllowedError]
              # @raise [Anthropic::Models::BetaCredentialHostRestrictedError]
              # @raise [Anthropic::Models::BetaCredentialLimitExceededError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::BetaCredentialAlreadyExistsError]
              # @raise [Anthropic::Models::BetaCredentialHostInUseError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialCreateParams
              def create(bundle_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialCreateParams.dump_request(
                    params,
                    :bundle_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_CREDENTIALS_CREATE,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_created_id: "anthropic.organization.claude_tag.bundle.credential.id",
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/credentials",
                  method: :post,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/credentials", bundle_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Get one credential of a Bundle. No secret is returned.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialRetrieveParams}
              # for more details.
              #
              # @overload retrieve(credential_id, bundle_id:, betas: nil, request_options: {})
              #
              # @param credential_id [String] Path param: The credential's identifier, starting with `apc_`.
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
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialRetrieveParams
              def retrieve(credential_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialRetrieveParams.dump_request(
                    params,
                    :credential_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_CREDENTIALS_RETRIEVE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.credential.id" => credential_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}",
                  method: :get,
                  path: [
                    "v1/organizations/claude_tag/bundles/%1$s/credentials/%2$s",
                    bundle_id,
                    credential_id
                  ],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Change a credential of a Bundle. It keeps its identifier. If any field is
              # refused, no field is stored. A field left out is unchanged. You must include the
              # secret if the update lets the credential match requests that it did not match
              # before or changes a setting in `auth`. A credential whose `read_only` is true is
              # changed in claude.ai.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialUpdateParams}
              # for more details.
              #
              # @overload update(credential_id, bundle_id:, allowed_hosts: nil, auth: nil, display_name: nil, path_prefixes: nil, betas: nil, request_options: {})
              #
              # @param credential_id [String] Path param: The credential's identifier, starting with `apc_`.
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param allowed_hosts [Array<String>] Body param: The hosts to send the credential to, as the whole list.
              #
              # @param auth [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate] Body param: How the credential authenticates.
              #
              # @param display_name [String] Body param: A single-line name, up to 255 characters.
              #
              # @param path_prefixes [Array<String>, nil] Body param: The starts of the paths to send the credential to, as the whole…
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCMEKNotRuledOutError]
              # @raise [Anthropic::Models::BetaCMEKOperationUnsupportedError]
              # @raise [Anthropic::Models::BetaCredentialAuthRequiredError]
              # @raise [Anthropic::Models::BetaCredentialHostNotAllowedError]
              # @raise [Anthropic::Models::BetaCredentialHostRestrictedError]
              # @raise [Anthropic::Models::BetaCredentialLimitExceededError]
              # @raise [Anthropic::Models::BetaCredentialReadOnlyError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::BetaRemoteSessionsNotEnabledError]
              # @raise [Anthropic::Models::BetaCredentialAlreadyExistsError]
              # @raise [Anthropic::Models::BetaCredentialHostInUseError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialUpdateParams
              def update(credential_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialUpdateParams.dump_request(
                    params,
                    :credential_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_CREDENTIALS_UPDATE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.credential.id" => credential_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}",
                  method: :post,
                  path: [
                    "v1/organizations/claude_tag/bundles/%1$s/credentials/%2$s",
                    bundle_id,
                    credential_id
                  ],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # List the credentials a Bundle holds, newest first by `created_at`. No secret is
              # returned.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialListParams}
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
              # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential>]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialListParams
              def list(bundle_id, params = {})
                query_params = [:limit, :page]
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialListParams.dump_request(
                    params,
                    :bundle_id
                  )
                query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_CREDENTIALS_LIST,
                  span_attributes: {"anthropic.organization.claude_tag.bundle.id" => bundle_id},
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/credentials",
                  span_query: %w[limit page],
                  method: :get,
                  path: ["v1/organizations/claude_tag/bundles/%1$s/credentials", bundle_id],
                  query: query,
                  headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                  page: Anthropic::Internal::PageCursor,
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential,
                  options: {
                    extra_headers: {"anthropic-beta" => "experimental-claude-tag-2026-10-21"},
                    **options
                  }
                )
              end

              # Delete a credential and the access to hosts that it gave. Claude Tag stops
              # sending it within about a minute. This does not revoke the secret at the
              # service. You cannot undo a deletion.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialDeleteParams}
              # for more details.
              #
              # @overload delete(credential_id, bundle_id:, betas: nil, request_options: {})
              #
              # @param credential_id [String] Path param: The credential's identifier, starting with `apc_`.
              #
              # @param bundle_id [String] Path param: The Bundle's identifier, starting with `capp_`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaBundleOnCallError]
              # @raise [Anthropic::Models::BetaCredentialReadOnlyError]
              # @raise [Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagCredentialsNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledError]
              # @raise [Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedError]
              # @raise [Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredError]
              # @raise [Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictError]
              #
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleCredential]
              #
              # @see Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialDeleteParams
              def delete(credential_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialDeleteParams.dump_request(
                    params,
                    :credential_id
                  )
                bundle_id =
                  parsed.delete(:bundle_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CLAUDE_TAG_BUNDLES_CREDENTIALS_DELETE,
                  span_attributes: {
                    "anthropic.organization.claude_tag.bundle.id" => bundle_id,
                    "anthropic.organization.claude_tag.bundle.credential.id" => credential_id
                  },
                  span_route: "/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}",
                  method: :delete,
                  path: [
                    "v1/organizations/claude_tag/bundles/%1$s/credentials/%2$s",
                    bundle_id,
                    credential_id
                  ],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleCredential,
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
