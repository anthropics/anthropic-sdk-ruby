# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Credentials#delete
            class BetaClaudeTagDeletedBundleCredential < Anthropic::Internal::Type::BaseModel
              # @!attribute bundle_credential_id
              #   The identifier the credential had.
              #
              #   @return [String]
              required :bundle_credential_id, String

              # @!attribute type
              #
              #   @return [Symbol, :bundle_credential_deleted]
              required :type, const: :bundle_credential_deleted

              # @!method initialize(bundle_credential_id:, type: :bundle_credential_deleted)
              #   Confirms that a credential was deleted.
              #
              #   @param bundle_credential_id [String] The identifier the credential had.
              #
              #   @param type [Symbol, :bundle_credential_deleted]
            end
          end
        end
      end
    end
  end
end
