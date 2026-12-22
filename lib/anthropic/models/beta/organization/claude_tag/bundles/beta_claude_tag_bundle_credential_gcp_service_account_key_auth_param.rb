# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam < Anthropic::Internal::Type::BaseModel
              # @!attribute key
              #   The JSON key file of a Google Cloud service account. Never returned.
              #
              #   @return [String]
              required :key, String, sensitive: true

              # @!attribute scope
              #   One or more OAuth scopes, separated by spaces.
              #
              #   @return [String]
              required :scope, String

              # @!attribute type
              #
              #   @return [Symbol, :gcp_service_account_key]
              required :type, const: :gcp_service_account_key

              # @!attribute subject
              #   The email address of the Google Workspace user to act as. Null acts as the
              #   service account.
              #
              #   @return [String, nil]
              optional :subject, String, nil?: true

              # @!method initialize(key:, scope:, subject: nil, type: :gcp_service_account_key)
              #   Send an access token that Claude Tag gets with a Google Cloud service-account
              #   key.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam}
              #   for more details.
              #
              #   @param key [String] The JSON key file of a Google Cloud service account. Never returned.
              #
              #   @param scope [String] One or more OAuth scopes, separated by spaces.
              #
              #   @param subject [String, nil] The email address of the Google Workspace user to act as.
              #
              #   @param type [Symbol, :gcp_service_account_key]
            end
          end
        end
      end
    end
  end
end
