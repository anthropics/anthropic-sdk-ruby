# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth < Anthropic::Internal::Type::BaseModel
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

              # @!attribute jwt_lifetime_seconds
              #   How many seconds each JWT is valid.
              #
              #   @return [Integer]
              required :jwt_lifetime_seconds, Integer

              # @!attribute scope
              #   The JWT's `scope` claim. Null when it has none.
              #
              #   @return [String, nil]
              required :scope, String, nil?: true

              # @!attribute subject
              #   The JWT's `sub` claim. Null when it has none.
              #
              #   @return [String, nil]
              required :subject, String, nil?: true

              # @!attribute token_endpoint
              #   The URL that exchanges the JWT for an access token.
              #
              #   @return [String]
              required :token_endpoint, String, sensitive: true

              # @!attribute type
              #
              #   @return [Symbol, :oauth2_jwt_bearer]
              required :type, const: :oauth2_jwt_bearer

              # @!method initialize(audience:, issuer:, jwt_lifetime_seconds:, scope:, subject:, token_endpoint:, type: :oauth2_jwt_bearer)
              #   An access token that Claude Tag gets with a signed JWT (RFC 7523).
              #
              #   @param audience [String] The JWT's `aud` claim.
              #
              #   @param issuer [String] The JWT's `iss` claim.
              #
              #   @param jwt_lifetime_seconds [Integer] How many seconds each JWT is valid.
              #
              #   @param scope [String, nil] The JWT's `scope` claim. Null when it has none.
              #
              #   @param subject [String, nil] The JWT's `sub` claim. Null when it has none.
              #
              #   @param token_endpoint [String] The URL that exchanges the JWT for an access token.
              #
              #   @param type [Symbol, :oauth2_jwt_bearer]
            end
          end
        end
      end
    end
  end
end
