# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The JWT's `aud` claim.
              sig { returns(String) }
              attr_accessor :audience

              # The JWT's `iss` claim.
              sig { returns(String) }
              attr_accessor :issuer

              # An unencrypted RSA private key in PEM format. Never returned.
              sig { returns(String) }
              attr_accessor :private_key

              # The HTTPS URL that exchanges the JWT for an access token.
              sig { returns(String) }
              attr_accessor :token_endpoint

              sig { returns(Symbol) }
              attr_accessor :type

              # How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :jwt_lifetime_seconds

              # The JWT's `scope` claim. Null sends none.
              sig { returns(T.nilable(String)) }
              attr_accessor :scope

              # The JWT's `sub` claim. Null sends none.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              # Send an access token that Claude Tag gets with a signed JWT (RFC 7523).
              sig do
                params(
                  audience: String,
                  issuer: String,
                  private_key: String,
                  token_endpoint: String,
                  jwt_lifetime_seconds: T.nilable(Integer),
                  scope: T.nilable(String),
                  subject: T.nilable(String),
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The JWT's `aud` claim.
                audience:,
                # The JWT's `iss` claim.
                issuer:,
                # An unencrypted RSA private key in PEM format. Never returned.
                private_key:,
                # The HTTPS URL that exchanges the JWT for an access token.
                token_endpoint:,
                # How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.
                jwt_lifetime_seconds: nil,
                # The JWT's `scope` claim. Null sends none.
                scope: nil,
                # The JWT's `sub` claim. Null sends none.
                subject: nil,
                type: :oauth2_jwt_bearer
              )
              end

              sig do
                override.returns(
                  {
                    audience: String,
                    issuer: String,
                    private_key: String,
                    token_endpoint: String,
                    type: Symbol,
                    jwt_lifetime_seconds: T.nilable(Integer),
                    scope: T.nilable(String),
                    subject: T.nilable(String)
                  }
                )
              end
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
