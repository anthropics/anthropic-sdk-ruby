# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Domains#update
            class DomainUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute bundle_id
              #   The Bundle's identifier, starting with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute domain_id
              #   The Bundle Domain's identifier, starting with `apr_`.
              #
              #   @return [String]
              required :domain_id, String

              # @!attribute action
              #   What happens to those requests.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock, nil]
              optional :action,
                       union: -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction
                       }

              # @!attribute match
              #   The requests to cover.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate, nil]
              optional :match,
                       -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate
                       }

              # @!attribute betas
              #   This endpoint is in beta: requests must send
              #   `experimental-claude-tag-2026-10-21` in this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(bundle_id:, domain_id:, action: nil, match: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::DomainUpdateParams}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param domain_id [String] The Bundle Domain's identifier, starting with `apr_`.
              #
              #   @param action [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock] What happens to those requests.
              #
              #   @param match [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate] The requests to cover.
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
