# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The JWT's `aud` claim.
              sig { returns(String) }
              attr_accessor :audience

              # The JWT's `iss` claim.
              sig { returns(String) }
              attr_accessor :issuer

              # How many seconds each JWT is valid.
              sig { returns(Integer) }
              attr_accessor :jwt_lifetime_seconds

              # The JWT's `scope` claim. Null when it has none.
              sig { returns(T.nilable(String)) }
              attr_accessor :scope

              # The JWT's `sub` claim. Null when it has none.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              # The URL that exchanges the JWT for an access token.
              sig { returns(String) }
              attr_accessor :token_endpoint

              sig { returns(Symbol) }
              attr_accessor :type

              # An access token that Claude Tag gets with a signed JWT (RFC 7523).
              sig do
                params(
                  audience: String,
                  issuer: String,
                  jwt_lifetime_seconds: Integer,
                  scope: T.nilable(String),
                  subject: T.nilable(String),
                  token_endpoint: String,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The JWT's `aud` claim.
                audience:,
                # The JWT's `iss` claim.
                issuer:,
                # How many seconds each JWT is valid.
                jwt_lifetime_seconds:,
                # The JWT's `scope` claim. Null when it has none.
                scope:,
                # The JWT's `sub` claim. Null when it has none.
                subject:,
                # The URL that exchanges the JWT for an access token.
                token_endpoint:,
                type: :oauth2_jwt_bearer
              )
              end

              sig do
                override.returns(
                  {
                    audience: String,
                    issuer: String,
                    jwt_lifetime_seconds: Integer,
                    scope: T.nilable(String),
                    subject: T.nilable(String),
                    token_endpoint: String,
                    type: Symbol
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
