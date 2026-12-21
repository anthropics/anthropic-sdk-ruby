# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class ClaudeTag
          class Bundles
            sig do
              returns(
                Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Plugins
              )
            end
            attr_reader :plugins

            sig do
              returns(
                Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Repositories
              )
            end
            attr_reader :repositories

            sig do
              returns(
                Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Credentials
              )
            end
            attr_reader :credentials

            sig do
              returns(
                Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Domains
              )
            end
            attr_reader :domains

            sig do
              returns(
                Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Targets
              )
            end
            attr_reader :targets

            # Create a Bundle. The new Bundle grants nothing and is not attached to anything.
            # Two Bundles can have the same `display_name`, so sending the request again
            # creates a second Bundle. After a timeout or a 5xx error, wait briefly, then list
            # the Bundles before you send the request again. The request returns 400 if the
            # organization already has 400 or more Bundles.
            sig do
              params(
                display_name: String,
                description: T.nilable(String),
                instructions: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Organization::ClaudeTag::BetaClaudeTagBundle
              )
            end
            def create(
              # Body param: The Bundle's name: a single line of up to 200 bytes (UTF-8) that is
              # not blank. Another Bundle can have the same name.
              display_name:,
              # Body param: What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and
              # trailing white space is removed. If null or blank, the Bundle has no
              # description.
              description: nil,
              # Body param: Instructions for Claude, up to 10,000 bytes (UTF-8), added to the
              # instructions of every session that can use the Bundle. If null or empty, the
              # Bundle has no instructions.
              instructions: nil,
              # Header param: This endpoint is in beta: requests must send
              # `experimental-claude-tag-2026-10-21` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # Get one Bundle. What the Bundle grants is not returned. Get Bundle Plugins, Get
            # Bundle Repositories, List Bundle Credentials, and List Bundle Domains return its
            # Plugins, repositories, credentials (without any secret), and domains.
            sig do
              params(
                bundle_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Organization::ClaudeTag::BetaClaudeTagBundle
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

            # Change a Bundle's name, description, or instructions. The update is partial: a
            # field left out is unchanged. To clear `description` or `instructions`, send null
            # or an empty string. The later of two updates wins. Sessions that start after the
            # change use the new instructions; sessions already running keep the ones they
            # started with. Some Bundles are managed in claude.ai, and an update of one
            # returns 400.
            sig do
              params(
                bundle_id: String,
                description: T.nilable(String),
                display_name: String,
                instructions: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Organization::ClaudeTag::BetaClaudeTagBundle
              )
            end
            def update(
              # Path param: The Bundle's identifier, starting with `capp_`.
              bundle_id,
              # Body param: What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and
              # trailing white space is removed. Null or blank clears it.
              description: nil,
              # Body param: The Bundle's name: a single line of up to 200 bytes (UTF-8) that is
              # not blank. Another Bundle can have the same name.
              display_name: nil,
              # Body param: Instructions for Claude, up to 10,000 bytes (UTF-8), added to the
              # instructions of every session that can use the Bundle. Null or an empty string
              # clears them.
              instructions: nil,
              # Header param: This endpoint is in beta: requests must send
              # `experimental-claude-tag-2026-10-21` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # List the organization's Bundles, newest first by `created_at`. A Bundle that
            # Claude Tag manages for itself is not listed.
            sig do
              params(
                limit: Integer,
                page: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Organization::ClaudeTag::BetaClaudeTagBundle
                ]
              )
            end
            def list(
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

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
