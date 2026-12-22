# frozen_string_literal: true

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

              discriminator :type

              # The credential sends fixed headers.
              variant :bearer,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth
                      }

              # The credential sends a username and password by HTTP Basic authentication. Neither is returned.
              variant :basic,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth
                      }

              # A credential of the type `anthropic_oidc`, which is managed in claude.ai.
              variant :anthropic_oidc,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth
                      }

              # A credential of the type `aws_sigv4`, which is managed in claude.ai.
              variant :aws_sigv4,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth
                      }

              # A credential of the type `body_param`, which is managed in claude.ai.
              variant :body_param,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth
                      }

              # An access token that Claude Tag gets with a Google Cloud service-account key.
              variant :gcp_service_account_key,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth
                      }

              # A credential of the type `mcp_oauth`, which is managed in claude.ai.
              variant :mcp_oauth,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth
                      }

              # A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.
              variant :oauth2_authorization_code,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth
                      }

              # A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.
              variant :oauth2_client_credentials,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth
                      }

              # An access token that Claude Tag gets with a signed JWT (RFC 7523).
              variant :oauth2_jwt_bearer,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth
                      }

              # A credential of the type `gcp_iap`, which is managed in claude.ai.
              variant :gcp_iap,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth
                      }

              module Type
                extend Anthropic::Internal::Type::Enum

                BEARER = :bearer
                BASIC = :basic
                ANTHROPIC_OIDC = :anthropic_oidc
                AWS_SIGV4 = :aws_sigv4
                BODY_PARAM = :body_param
                GCP_SERVICE_ACCOUNT_KEY = :gcp_service_account_key
                MCP_OAUTH = :mcp_oauth
                OAUTH2_AUTHORIZATION_CODE = :oauth2_authorization_code
                OAUTH2_CLIENT_CREDENTIALS = :oauth2_client_credentials
                OAUTH2_JWT_BEARER = :oauth2_jwt_bearer
                GCP_IAP = :gcp_iap

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth}
              # for more details.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader>] :headers The headers it sends. Their values are never returned.
              #
              #   @option args [String, String, nil] :scope The scope of its access tokens.
              #
              #   @option args [String, nil] :subject The email address of the Google Workspace user it acts as.
              #
              #   @option args [String] :audience The JWT's `aud` claim.
              #
              #   @option args [String] :issuer The JWT's `iss` claim.
              #
              #   @option args [Integer] :jwt_lifetime_seconds How many seconds each JWT is valid.
              #
              #   @option args [String] :token_endpoint The URL that exchanges the JWT for an access token.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth]
              def self.new(type:, **args)
                case type.to_sym
                when :bearer
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth.new(
                    **args
                  )
                when :basic
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth.new(
                    **args
                  )
                when :anthropic_oidc
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth.new(
                    **args
                  )
                when :aws_sigv4
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth.new(
                    **args
                  )
                when :body_param
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth.new(
                    **args
                  )
                when :gcp_service_account_key
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth.new(
                    **args
                  )
                when :mcp_oauth
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth.new(
                    **args
                  )
                when :oauth2_authorization_code
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth.new(
                    **args
                  )
                when :oauth2_client_credentials
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth.new(
                    **args
                  )
                when :oauth2_jwt_bearer
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth.new(
                    **args
                  )
                when :gcp_iap
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth.new(
                    **args
                  )
                else
                  raise ArgumentError, "unknown type: #{type}"
                end
              end
            end
          end
        end
      end
    end
  end
end
