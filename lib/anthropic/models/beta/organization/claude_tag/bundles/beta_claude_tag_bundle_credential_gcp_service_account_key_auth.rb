# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute scope
              #   The scope of its access tokens.
              #
              #   @return [String]
              required :scope, String

              # @!attribute subject
              #   The email address of the Google Workspace user it acts as. Null when it acts as
              #   the service account.
              #
              #   @return [String, nil]
              required :subject, String, nil?: true

              # @!attribute type
              #
              #   @return [Symbol, :gcp_service_account_key]
              required :type, const: :gcp_service_account_key

              # @!method initialize(scope:, subject:, type: :gcp_service_account_key)
              #   An access token that Claude Tag gets with a Google Cloud service-account key.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth}
              #   for more details.
              #
              #   @param scope [String] The scope of its access tokens.
              #
              #   @param subject [String, nil] The email address of the Google Workspace user it acts as.
              #
              #   @param type [Symbol, :gcp_service_account_key]
            end
          end
        end
      end
    end
  end
end
