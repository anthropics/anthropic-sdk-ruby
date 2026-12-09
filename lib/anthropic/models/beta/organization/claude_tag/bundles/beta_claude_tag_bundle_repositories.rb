# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Repositories#retrieve
            class BetaClaudeTagBundleRepositories < Anthropic::Internal::Type::BaseModel
              # @!attribute bundle_id
              #   The Bundle's identifier, starting with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute repositories
              #   Entries of the form `owner/repo`, or `owner/*` for every repository Claude's
              #   GitHub App reaches in that GitHub organization, with `host/` in front on a
              #   GitHub Enterprise host. Each is spelled as GitHub spells it now, and the list is
              #   sorted by code point after lowercasing.
              #
              #   @return [Array<String>]
              required :repositories, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute type
              #
              #   @return [Symbol, :bundle_repositories]
              required :type, const: :bundle_repositories

              # @!method initialize(bundle_id:, repositories:, type: :bundle_repositories)
              #   The GitHub repositories a Bundle grants Claude read and write access to.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param repositories [Array<String>] Entries of the form `owner/repo`, or `owner/*` for every repository Claude's Git
              #
              #   @param type [Symbol, :bundle_repositories]
            end
          end
        end
      end
    end
  end
end
