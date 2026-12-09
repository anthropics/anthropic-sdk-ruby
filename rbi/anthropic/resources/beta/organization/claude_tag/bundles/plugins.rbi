# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            class Plugins
              # Get the identifiers of the Plugins a Bundle holds.
              sig do
                params(
                  bundle_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins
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

              # Replace the Plugins a Bundle holds. `plugin_ids` replaces the whole list, null
              # or an empty list clears it, and leaving it out changes nothing. Each Plugin the
              # update adds must be available to the organization; one the Bundle already holds
              # can always be kept. The later of two updates wins. Some Bundles are managed in
              # claude.ai, and an update of one returns 400.
              sig do
                params(
                  bundle_id: String,
                  plugin_ids: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins
                )
              end
              def update(
                # Path param: The Bundle's identifier, starting with `capp_`.
                bundle_id,
                # Body param: The Plugins the Bundle is to hold, which replace the whole list.
                # Each one the update adds is an identifier starting with `plugin_`, and entries
                # the Bundle already holds can be sent back as they are. At most 200 distinct
                # entries when the update adds one. Null or an empty list clears it.
                plugin_ids: nil,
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
