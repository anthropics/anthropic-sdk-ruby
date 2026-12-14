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

              # @!attribute read_only_repositories
              #   The repositories with read-only access, spelled and sorted like `repositories`.
              #   A repository with write access is only in `repositories`.
              #
              #   @return [Array<String>]
              required :read_only_repositories, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute repositories
              #   The repositories with write access. Entries of the form `owner/repo`, or
              #   `owner/*` for every repository Claude's GitHub App reaches in that GitHub
              #   organization, with `host/` in front on a GitHub Enterprise host. Each is spelled
              #   as GitHub spells it now, and the list is sorted by code point after lowercasing.
              #
              #   @return [Array<String>]
              required :repositories, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute type
              #
              #   @return [Symbol, :bundle_repositories]
              required :type, const: :bundle_repositories

              # @!method initialize(bundle_id:, read_only_repositories:, repositories:, type: :bundle_repositories)
              #   The GitHub repositories a Bundle grants Claude write access or read-only access
              #   to.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param read_only_repositories [Array<String>] The repositories with read-only access, spelled and sorted like `repositories`.
              #
              #   @param repositories [Array<String>] The repositories with write access.
              #
              #   @param type [Symbol, :bundle_repositories]
            end
          end
        end
      end
    end
  end
end
