# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # How a credential authenticates. A response can have a type that is not listed
            # here.
            module BetaClaudeTagBundleCredentialAuth
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BEARER =
                  T.let(
                    :bearer,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                BASIC =
                  T.let(
                    :basic,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                ANTHROPIC_OIDC =
                  T.let(
                    :anthropic_oidc,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                AWS_SIGV4 =
                  T.let(
                    :aws_sigv4,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                BODY_PARAM =
                  T.let(
                    :body_param,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                GCP_SERVICE_ACCOUNT_KEY =
                  T.let(
                    :gcp_service_account_key,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                MCP_OAUTH =
                  T.let(
                    :mcp_oauth,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                OAUTH2_AUTHORIZATION_CODE =
                  T.let(
                    :oauth2_authorization_code,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                OAUTH2_CLIENT_CREDENTIALS =
                  T.let(
                    :oauth2_client_credentials,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                OAUTH2_JWT_BEARER =
                  T.let(
                    :oauth2_jwt_bearer,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )
                GCP_IAP =
                  T.let(
                    :gcp_iap,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Variants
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
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type::OrSymbol,
                  headers:
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader::OrHash
                    ],
                  scope: T.any(String, T.nilable(String)),
                  subject: T.nilable(String),
                  audience: String,
                  issuer: String,
                  jwt_lifetime_seconds: Integer,
                  token_endpoint: String
                ).returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Variants
                )
              end
              def self.new(
                type:,
                # The headers it sends. Their values are never returned.
                headers: nil,
                # The scope of its access tokens.
                scope: nil,
                # The email address of the Google Workspace user it acts as. Null when it acts as
                # the service account.
                subject: nil,
                # The JWT's `aud` claim.
                audience: nil,
                # The JWT's `iss` claim.
                issuer: nil,
                # How many seconds each JWT is valid.
                jwt_lifetime_seconds: nil,
                # The URL that exchanges the JWT for an access token.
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
