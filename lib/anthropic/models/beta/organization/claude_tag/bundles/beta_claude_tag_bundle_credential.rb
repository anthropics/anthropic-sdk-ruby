# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Credentials#create
            class BetaClaudeTagBundleCredential < Anthropic::Internal::Type::BaseModel
              # @!attribute id
              #   The credential's identifier. Starts with `apc_`.
              #
              #   @return [String]
              required :id, String

              # @!attribute allowed_hosts
              #   The hosts the credential is sent to. An entry is a hostname, or `*.` followed by
              #   a domain, which covers the hosts under that domain and not the domain itself.
              #   Never empty.
              #
              #   @return [Array<String>]
              required :allowed_hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute auth
              #   How the credential authenticates.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth]
              required :auth,
                       union: -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth
                       }

              # @!attribute bundle_id
              #   The Bundle's identifier. Starts with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute created_at
              #   Time the credential was created.
              #
              #   @return [Time]
              required :created_at, Time

              # @!attribute display_name
              #   The credential's name. Always set.
              #
              #   @return [String]
              required :display_name, String

              # @!attribute last_used_at
              #   Time the credential was last sent. Null when it never was. It can trail the last
              #   use.
              #
              #   @return [Time, nil]
              required :last_used_at, Time, nil?: true

              # @!attribute path_prefixes
              #   The starts of the paths the credential is sent to. Empty when every path is
              #   allowed. Null when `read_only` is true.
              #
              #   @return [Array<String>, nil]
              required :path_prefixes, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute read_only
              #   True when this API cannot update or delete the credential. A person changes it
              #   in claude.ai.
              #
              #   @return [Boolean]
              required :read_only, Anthropic::Internal::Type::Boolean

              # @!attribute type
              #
              #   @return [Symbol, :bundle_credential]
              required :type, const: :bundle_credential

              # @!attribute updated_at
              #   Time of the last change to the credential.
              #
              #   @return [Time]
              required :updated_at, Time

              # @!method initialize(id:, allowed_hosts:, auth:, bundle_id:, created_at:, display_name:, last_used_at:, path_prefixes:, read_only:, updated_at:, type: :bundle_credential)
              #   A secret a Bundle holds for an outside service. Claude Tag adds it to the
              #   requests that a session sends to that service, and does not give it to the
              #   session.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential}
              #   for more details.
              #
              #   @param id [String] The credential's identifier. Starts with `apc_`.
              #
              #   @param allowed_hosts [Array<String>] The hosts the credential is sent to.
              #
              #   @param auth [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth] How the credential authenticates.
              #
              #   @param bundle_id [String] The Bundle's identifier. Starts with `capp_`.
              #
              #   @param created_at [Time] Time the credential was created.
              #
              #   @param display_name [String] The credential's name. Always set.
              #
              #   @param last_used_at [Time, nil] Time the credential was last sent. Null when it never was.
              #
              #   @param path_prefixes [Array<String>, nil] The starts of the paths the credential is sent to.
              #
              #   @param read_only [Boolean] True when this API cannot update or delete the credential.
              #
              #   @param updated_at [Time] Time of the last change to the credential.
              #
              #   @param type [Symbol, :bundle_credential]
            end
          end
        end
      end
    end
  end
end
