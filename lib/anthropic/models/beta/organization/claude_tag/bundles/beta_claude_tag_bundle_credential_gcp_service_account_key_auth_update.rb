# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :gcp_service_account_key]
              required :type, const: :gcp_service_account_key

              # @!attribute key
              #   The JSON key file of a Google Cloud service account. Required when the update
              #   changes another field of `auth` or lets the credential match requests that it
              #   did not match before. Never returned.
              #
              #   @return [String, nil]
              optional :key, String, sensitive: true

              # @!attribute scope
              #   One or more OAuth scopes, separated by spaces.
              #
              #   @return [String, nil]
              optional :scope, String

              # @!attribute subject
              #   The email address of the Google Workspace user to act as. Null acts as the
              #   service account.
              #
              #   @return [String, nil]
              optional :subject, String, nil?: true

              # @!method initialize(key: nil, scope: nil, subject: nil, type: :gcp_service_account_key)
              #   Send an access token that Claude Tag gets with a Google Cloud service-account
              #   key. A field left out is unchanged.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate}
              #   for more details.
              #
              #   @param key [String] The JSON key file of a Google Cloud service account.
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
