# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Domains#delete
            class BetaClaudeTagDeletedBundleDomain < Anthropic::Internal::Type::BaseModel
              # @!attribute bundle_domain_id
              #   The identifier the Bundle Domain had.
              #
              #   @return [String]
              required :bundle_domain_id, String

              # @!attribute type
              #
              #   @return [Symbol, :bundle_domain_deleted]
              required :type, const: :bundle_domain_deleted

              # @!method initialize(bundle_domain_id:, type: :bundle_domain_deleted)
              #   Confirms that a Bundle Domain was deleted.
              #
              #   @param bundle_domain_id [String] The identifier the Bundle Domain had.
              #
              #   @param type [Symbol, :bundle_domain_deleted]
            end
          end
        end
      end
    end
  end
end
