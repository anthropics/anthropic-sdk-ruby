# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # How the credential authenticates.
            module BetaClaudeTagBundleCredentialAuthUpdate
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BEARER =
                  T.let(
                    :bearer,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::TaggedSymbol
                  )
                BASIC =
                  T.let(
                    :basic,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::TaggedSymbol
                  )
                GCP_SERVICE_ACCOUNT_KEY =
                  T.let(
                    :gcp_service_account_key,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::TaggedSymbol
                  )
                OAUTH2_JWT_BEARER =
                  T.let(
                    :oauth2_jwt_bearer,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Variants
                  ]
                )
              end
              def self.variants
              end

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              sig do
                params(
                  type:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Type::OrSymbol,
                  headers:
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam::OrHash
                    ],
                  password: String,
                  username: String,
                  key: String,
                  scope: T.any(String, T.nilable(String)),
                  subject: T.nilable(String),
                  audience: String,
                  issuer: String,
                  jwt_lifetime_seconds: T.nilable(Integer),
                  private_key: String,
                  token_endpoint: String
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate::Variants
                )
              end
              def self.new(
                type:,
                # The headers to send, 1 to 16.
                headers: nil,
                # The password, up to 8,192 bytes. It can be empty. Never returned.
                password: nil,
                # The username, 1 to 512 bytes. Never returned.
                username: nil,
                # The JSON key file of a Google Cloud service account. Required when the update
                # changes another field of `auth` or lets the credential match requests that it
                # did not match before. Never returned.
                key: nil,
                # One or more OAuth scopes, separated by spaces.
                scope: nil,
                # The email address of the Google Workspace user to act as. Null acts as the
                # service account.
                subject: nil,
                # The JWT's `aud` claim.
                audience: nil,
                # The JWT's `iss` claim.
                issuer: nil,
                # How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.
                jwt_lifetime_seconds: nil,
                # An unencrypted RSA private key in PEM format. Required when the update changes
                # another field of `auth` or lets the credential match requests that it did not
                # match before. A new key sent alone keeps the current `token_endpoint`, so check
                # that URL first. Never returned.
                private_key: nil,
                # The HTTPS URL that exchanges the JWT for an access token.
                token_endpoint: nil
              )
              end
            end
          end
        end
      end
    end
  end
end
