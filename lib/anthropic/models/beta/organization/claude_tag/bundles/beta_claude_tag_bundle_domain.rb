# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Domains#create
            class BetaClaudeTagBundleDomain < Anthropic::Internal::Type::BaseModel
              # @!attribute id
              #   The Bundle Domain's identifier. Starts with `apr_`.
              #
              #   @return [String]
              required :id, String

              # @!attribute action
              #   What happens to those requests.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock]
              required :action,
                       union: -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction
                       }

              # @!attribute bundle_id
              #   The Bundle's identifier. Starts with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute created_at
              #   Time the Bundle Domain was created.
              #
              #   @return [Time]
              required :created_at, Time

              # @!attribute match
              #   The requests it covers.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch]
              required :match,
                       -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch
                       }

              # @!attribute read_only
              #   True when this API cannot update or delete the Bundle Domain.
              #
              #   @return [Boolean]
              required :read_only, Anthropic::Internal::Type::Boolean

              # @!attribute type
              #
              #   @return [Symbol, :bundle_domain]
              required :type, const: :bundle_domain

              # @!attribute updated_at
              #   Time of the last change to the Bundle Domain.
              #
              #   @return [Time]
              required :updated_at, Time

              # @!method initialize(id:, action:, bundle_id:, created_at:, match:, read_only:, updated_at:, type: :bundle_domain)
              #   A network rule of a Bundle. It allows or blocks requests in the sessions that
              #   can use the Bundle.
              #
              #   @param id [String] The Bundle Domain's identifier. Starts with `apr_`.
              #
              #   @param action [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock] What happens to those requests.
              #
              #   @param bundle_id [String] The Bundle's identifier. Starts with `capp_`.
              #
              #   @param created_at [Time] Time the Bundle Domain was created.
              #
              #   @param match [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch] The requests it covers.
              #
              #   @param read_only [Boolean] True when this API cannot update or delete the Bundle Domain.
              #
              #   @param updated_at [Time] Time of the last change to the Bundle Domain.
              #
              #   @param type [Symbol, :bundle_domain]
            end
          end
        end
      end
    end
  end
end
