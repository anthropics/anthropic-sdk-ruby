# typed: strong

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
              sig do
                params(
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories
                )
              end
              def retrieve(
                # The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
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
              sig do
                params(
                  bundle_id: String,
                  read_only_repositories: T.nilable(T::Array[String]),
                  repositories: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories
                )
              end
              def update(
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # Body param: The whole list of repositories with read-only access. Each entry the
                # update adds has the form `owner/repo`. Order and letter case are ignored. At
                # most 1,000 distinct entries when the update adds one. Null or an empty list
                # clears it.
                read_only_repositories: nil,
                # Body param: The whole list, in the forms a read returns. Order and letter case
                # are ignored. At most 1,000 distinct entries when the update adds one. Null or an
                # empty list clears it.
                repositories: nil,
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
