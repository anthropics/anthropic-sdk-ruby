# typed: strong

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
              sig do
                params(
                  bundle_id: String,
                  allowed_hosts: T::Array[String],
                  auth:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam::OrHash
                    ),
                  display_name: String,
                  path_prefixes: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
                )
              end
              def create(
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # Body param: The hosts to send the credential to. 1 to 100 entries. An entry is a
                # hostname, or `*.` followed by a domain.
                allowed_hosts:,
                # Body param: How the credential authenticates.
                auth:,
                # Body param: A single-line name, up to 255 characters.
                display_name:,
                # Body param: The starts of the paths to send the credential to. Up to 8 entries
                # of up to 128 bytes, each starting with `/`. Null or an empty list allows every
                # path.
                path_prefixes: nil,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Get one credential of a Bundle. No secret is returned.
              sig do
                params(
                  credential_id: String,
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
                )
              end
              def retrieve(
                # Path param: The credential's identifier, starting with `apc_`.
                credential_id,
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Change a credential of a Bundle. It keeps its identifier. If any field is
              # refused, no field is stored. A field left out is unchanged. You must include the
              # secret if the update lets the credential match requests that it did not match
              # before or changes a setting in `auth`. A credential whose `read_only` is true is
              # changed in claude.ai.
              sig do
                params(
                  credential_id: String,
                  bundle_id: String,
                  allowed_hosts: T::Array[String],
                  auth:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate::OrHash
                    ),
                  display_name: String,
                  path_prefixes: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
                )
              end
              def update(
                # Path param: The credential's identifier, starting with `apc_`.
                credential_id,
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # Body param: The hosts to send the credential to, as the whole list. 1 to 100
                # entries. An entry is a hostname, or `*.` followed by a domain.
                allowed_hosts: nil,
                # Body param: How the credential authenticates. Its `type` must match the
                # credential's. For `bearer` and `basic`, it replaces the whole object. For
                # `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is
                # unchanged.
                auth: nil,
                # Body param: A single-line name, up to 255 characters.
                display_name: nil,
                # Body param: The starts of the paths to send the credential to, as the whole
                # list. Up to 8 entries of up to 128 bytes, each starting with `/`. Null or an
                # empty list allows every path.
                path_prefixes: nil,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # List the credentials a Bundle holds, newest first by `created_at`. No secret is
              # returned.
              sig do
                params(
                  bundle_id: String,
                  limit: Integer,
                  page: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Internal::PageCursor[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
                  ]
                )
              end
              def list(
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # Query param: Number of items to return per page, between 1 and 100. Defaults
                # to 20.
                limit: nil,
                # Query param: Opaque cursor from a previous response's `next_page`.
                page: nil,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Delete a credential and the access to hosts that it gave. Claude Tag stops
              # sending it within about a minute. This does not revoke the secret at the
              # service. You cannot undo a deletion.
              sig do
                params(
                  credential_id: String,
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleCredential
                )
              end
              def delete(
                # Path param: The credential's identifier, starting with `apc_`.
                credential_id,
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # @api private
              sig do
                params(client: Anthropic::Client).returns(T.attached_class)
              end
              def self.new(client:)
              end
            end
          end
        end
      end
    end
  end
end
