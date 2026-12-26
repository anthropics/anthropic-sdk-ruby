# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Repositories#update
            class RepositoryUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute bundle_id
              #   The Bundle's identifier, starting with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute read_only_repositories
              #   The whole list of repositories with read-only access. Each entry the update adds
              #   has the form `owner/repo`. Order and letter case are ignored. At most 1,000
              #   distinct entries when the update adds one. Null or an empty list clears it.
              #
              #   @return [Array<String>, nil]
              optional :read_only_repositories, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute repositories
              #   The whole list, in the forms a read returns. Order and letter case are ignored.
              #   At most 1,000 distinct entries when the update adds one. Null or an empty list
              #   clears it.
              #
              #   @return [Array<String>, nil]
              optional :repositories, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute betas
              #   This endpoint is in beta: requests must send
              #   `experimental-claude-tag-2026-10-21` in this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(bundle_id:, read_only_repositories: nil, repositories: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::RepositoryUpdateParams}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param read_only_repositories [Array<String>, nil] The whole list of repositories with read-only access.
              #
              #   @param repositories [Array<String>, nil] The whole list, in the forms a read returns. Order and letter case are ignored.
              #
              #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send…
              #
              #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
            end
          end
        end
      end
    end
  end
end
