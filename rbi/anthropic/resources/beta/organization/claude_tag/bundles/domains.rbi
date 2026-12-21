# typed: strong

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
              sig do
                params(
                  bundle_id: String,
                  action:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock::OrHash
                    ),
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchParam::OrHash,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
                )
              end
              def create(
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # Body param: What happens to those requests.
                action:,
                # Body param: The requests to cover.
                match:,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Get one Bundle Domain.
              sig do
                params(
                  domain_id: String,
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
                )
              end
              def retrieve(
                # Path param: The Bundle Domain's identifier, starting with `apr_`.
                domain_id,
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Change a Bundle Domain. It keeps its identifier. A field left out is unchanged,
              # also inside `match`. A change of `action` must also send `ports`, `methods`, and
              # `path_patterns`.
              sig do
                params(
                  domain_id: String,
                  bundle_id: String,
                  action:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock::OrHash
                    ),
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate::OrHash,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
                )
              end
              def update(
                # Path param: The Bundle Domain's identifier, starting with `apr_`.
                domain_id,
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # Body param: What happens to those requests.
                action: nil,
                # Body param: The requests to cover.
                match: nil,
                # Header param: This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # List the hosts that a Bundle allows or blocks, newest first by `created_at`.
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
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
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

              # Delete a Bundle Domain. Requests that it allowed or blocked are then decided by
              # what else covers them.
              sig do
                params(
                  domain_id: String,
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleDomain
                )
              end
              def delete(
                # Path param: The Bundle Domain's identifier, starting with `apr_`.
                domain_id,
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
