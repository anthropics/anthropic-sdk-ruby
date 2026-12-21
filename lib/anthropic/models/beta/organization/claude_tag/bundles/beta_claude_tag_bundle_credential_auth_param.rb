# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # How the credential authenticates, with its secret.
            module BetaClaudeTagBundleCredentialAuthParam
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # Send fixed headers. Each replaces a header of the same name that the session sent.
              variant :bearer,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam
                      }

              # Send a username and password by HTTP Basic authentication.
              variant :basic,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam
                      }

              # Send an access token that Claude Tag gets with a Google Cloud service-account key.
              variant :gcp_service_account_key,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam
                      }

              # Send an access token that Claude Tag gets with a signed JWT (RFC 7523).
              variant :oauth2_jwt_bearer,
                      -> {
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam
                      }

              module Type
                extend Anthropic::Internal::Type::Enum

                BEARER = :bearer
                BASIC = :basic
                GCP_SERVICE_ACCOUNT_KEY = :gcp_service_account_key
                OAUTH2_JWT_BEARER = :oauth2_jwt_bearer

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthParam}
              # for more details.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthParam::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam>] :headers The headers to send, 1 to 16.
              #
              #   @option args [String] :password The password, up to 8,192 bytes. It can be empty. Never returned.
              #
              #   @option args [String] :username The username, 1 to 512 bytes. Never returned.
              #
              #   @option args [String] :key The JSON key file of a Google Cloud service account. Never returned.
              #
              #   @option args [String, String, nil] :scope One or more OAuth scopes, separated by spaces.
              #
              #   @option args [String, nil] :subject The email address of the Google Workspace user to act as.
              #
              #   @option args [String] :audience The JWT's `aud` claim.
              #
              #   @option args [String] :issuer The JWT's `iss` claim.
              #
              #   @option args [String] :private_key An unencrypted RSA private key in PEM format. Never returned.
              #
              #   @option args [String] :token_endpoint The HTTPS URL that exchanges the JWT for an access token.
              #
              #   @option args [Integer, nil] :jwt_lifetime_seconds How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam]
              def self.new(type:, **args)
                case type.to_sym
                when :bearer
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam.new(
                    **args
                  )
                when :basic
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam.new(
                    **args
                  )
                when :gcp_service_account_key
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam.new(
                    **args
                  )
                when :oauth2_jwt_bearer
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam.new(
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
