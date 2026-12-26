# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :oauth2_jwt_bearer]
              required :type, const: :oauth2_jwt_bearer

              # @!attribute audience
              #   The JWT's `aud` claim.
              #
              #   @return [String, nil]
              optional :audience, String

              # @!attribute issuer
              #   The JWT's `iss` claim.
              #
              #   @return [String, nil]
              optional :issuer, String

              # @!attribute jwt_lifetime_seconds
              #   How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.
              #
              #   @return [Integer, nil]
              optional :jwt_lifetime_seconds, Integer, nil?: true

              # @!attribute private_key
              #   An unencrypted RSA private key in PEM format. Required when the update changes
              #   another field of `auth` or lets the credential match requests that it did not
              #   match before. A new key sent alone keeps the current `token_endpoint`, so check
              #   that URL first. Never returned.
              #
              #   @return [String, nil]
              optional :private_key, String, sensitive: true

              # @!attribute scope
              #   The JWT's `scope` claim. Null sends none.
              #
              #   @return [String, nil]
              optional :scope, String, nil?: true

              # @!attribute subject
              #   The JWT's `sub` claim. Null sends none.
              #
              #   @return [String, nil]
              optional :subject, String, nil?: true

              # @!attribute token_endpoint
              #   The HTTPS URL that exchanges the JWT for an access token.
              #
              #   @return [String, nil]
              optional :token_endpoint, String, sensitive: true

              # @!method initialize(audience: nil, issuer: nil, jwt_lifetime_seconds: nil, private_key: nil, scope: nil, subject: nil, token_endpoint: nil, type: :oauth2_jwt_bearer)
              #   Send an access token that Claude Tag gets with a signed JWT (RFC 7523). A field
              #   left out is unchanged.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate}
              #   for more details.
              #
              #   @param audience [String] The JWT's `aud` claim.
              #
              #   @param issuer [String] The JWT's `iss` claim.
              #
              #   @param jwt_lifetime_seconds [Integer, nil] How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.
              #
              #   @param private_key [String] An unencrypted RSA private key in PEM format.
              #
              #   @param scope [String, nil] The JWT's `scope` claim. Null sends none.
              #
              #   @param subject [String, nil] The JWT's `sub` claim. Null sends none.
              #
              #   @param token_endpoint [String] The HTTPS URL that exchanges the JWT for an access token.
              #
              #   @param type [Symbol, :oauth2_jwt_bearer]
            end
          end
        end
      end
    end
  end
end
