# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate,
                    Anthropic::Internal::AnyHash
                  )
                end

              sig { returns(Symbol) }
              attr_accessor :type

              # The JWT's `aud` claim.
              sig { returns(T.nilable(String)) }
              attr_reader :audience

              sig { params(audience: String).void }
              attr_writer :audience

              # The JWT's `iss` claim.
              sig { returns(T.nilable(String)) }
              attr_reader :issuer

              sig { params(issuer: String).void }
              attr_writer :issuer

              # How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :jwt_lifetime_seconds

              # An unencrypted RSA private key in PEM format. Required when the update changes
              # another field of `auth` or lets the credential match requests that it did not
              # match before. A new key sent alone keeps the current `token_endpoint`, so check
              # that URL first. Never returned.
              sig { returns(T.nilable(String)) }
              attr_reader :private_key

              sig { params(private_key: String).void }
              attr_writer :private_key

              # The JWT's `scope` claim. Null sends none.
              sig { returns(T.nilable(String)) }
              attr_accessor :scope

              # The JWT's `sub` claim. Null sends none.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              # The HTTPS URL that exchanges the JWT for an access token.
              sig { returns(T.nilable(String)) }
              attr_reader :token_endpoint

              sig { params(token_endpoint: String).void }
              attr_writer :token_endpoint

              # Send an access token that Claude Tag gets with a signed JWT (RFC 7523). A field
              # left out is unchanged.
              sig do
                params(
                  audience: String,
                  issuer: String,
                  jwt_lifetime_seconds: T.nilable(Integer),
                  private_key: String,
                  scope: T.nilable(String),
                  subject: T.nilable(String),
                  token_endpoint: String,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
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
                # The JWT's `scope` claim. Null sends none.
                scope: nil,
                # The JWT's `sub` claim. Null sends none.
                subject: nil,
                # The HTTPS URL that exchanges the JWT for an access token.
                token_endpoint: nil,
                type: :oauth2_jwt_bearer
              )
              end

              sig do
                override.returns(
                  {
                    type: Symbol,
                    audience: String,
                    issuer: String,
                    jwt_lifetime_seconds: T.nilable(Integer),
                    private_key: String,
                    scope: T.nilable(String),
                    subject: T.nilable(String),
                    token_endpoint: String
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
