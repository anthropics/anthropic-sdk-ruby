# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam < Anthropic::Internal::Type::BaseModel
              # @!attribute audience
              #   The JWT's `aud` claim.
              #
              #   @return [String]
              required :audience, String

              # @!attribute issuer
              #   The JWT's `iss` claim.
              #
              #   @return [String]
              required :issuer, String

              # @!attribute private_key
              #   An unencrypted RSA private key in PEM format. Never returned.
              #
              #   @return [String]
              required :private_key, String, sensitive: true

              # @!attribute token_endpoint
              #   The HTTPS URL that exchanges the JWT for an access token.
              #
              #   @return [String]
              required :token_endpoint, String, sensitive: true

              # @!attribute type
              #
              #   @return [Symbol, :oauth2_jwt_bearer]
              required :type, const: :oauth2_jwt_bearer

              # @!attribute jwt_lifetime_seconds
              #   How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.
              #
              #   @return [Integer, nil]
              optional :jwt_lifetime_seconds, Integer, nil?: true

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

              # @!method initialize(audience:, issuer:, private_key:, token_endpoint:, jwt_lifetime_seconds: nil, scope: nil, subject: nil, type: :oauth2_jwt_bearer)
              #   Send an access token that Claude Tag gets with a signed JWT (RFC 7523).
              #
              #   @param audience [String] The JWT's `aud` claim.
              #
              #   @param issuer [String] The JWT's `iss` claim.
              #
              #   @param private_key [String] An unencrypted RSA private key in PEM format. Never returned.
              #
              #   @param token_endpoint [String] The HTTPS URL that exchanges the JWT for an access token.
              #
              #   @param jwt_lifetime_seconds [Integer, nil] How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.
              #
              #   @param scope [String, nil] The JWT's `scope` claim. Null sends none.
              #
              #   @param subject [String, nil] The JWT's `sub` claim. Null sends none.
              #
              #   @param type [Symbol, :oauth2_jwt_bearer]
            end
          end
        end
      end
    end
  end
end
