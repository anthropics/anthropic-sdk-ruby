# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredential < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The credential's identifier. Starts with `apc_`.
              sig { returns(String) }
              attr_accessor :id

              # The hosts the credential is sent to. An entry is a hostname, or `*.` followed by
              # a domain, which covers the hosts under that domain and not the domain itself.
              # Never empty.
              sig { returns(T::Array[String]) }
              attr_accessor :allowed_hosts

              # How the credential authenticates.
              sig do
                returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Variants
                )
              end
              attr_accessor :auth

              # The Bundle's identifier. Starts with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # Time the credential was created.
              sig { returns(Time) }
              attr_accessor :created_at

              # The credential's name. Always set.
              sig { returns(String) }
              attr_accessor :display_name

              # Time the credential was last sent. Null when it never was. It can trail the last
              # use.
              sig { returns(T.nilable(Time)) }
              attr_accessor :last_used_at

              # The starts of the paths the credential is sent to. Empty when every path is
              # allowed. Null when `read_only` is true.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :path_prefixes

              # True when this API cannot update or delete the credential. A person changes it
              # in claude.ai.
              sig { returns(T::Boolean) }
              attr_accessor :read_only

              sig { returns(Symbol) }
              attr_accessor :type

              # Time of the last change to the credential.
              sig { returns(Time) }
              attr_accessor :updated_at

              # A secret a Bundle holds for an outside service. Claude Tag adds it to the
              # requests that a session sends to that service, and does not give it to the
              # session.
              sig do
                params(
                  id: String,
                  allowed_hosts: T::Array[String],
                  auth:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAnthropicOIDCAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAWSSigV4Auth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBodyParamAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialMCPOAuthAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth::OrHash
                    ),
                  bundle_id: String,
                  created_at: Time,
                  display_name: String,
                  last_used_at: T.nilable(Time),
                  path_prefixes: T.nilable(T::Array[String]),
                  read_only: T::Boolean,
                  updated_at: Time,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The credential's identifier. Starts with `apc_`.
                id:,
                # The hosts the credential is sent to. An entry is a hostname, or `*.` followed by
                # a domain, which covers the hosts under that domain and not the domain itself.
                # Never empty.
                allowed_hosts:,
                # How the credential authenticates.
                auth:,
                # The Bundle's identifier. Starts with `capp_`.
                bundle_id:,
                # Time the credential was created.
                created_at:,
                # The credential's name. Always set.
                display_name:,
                # Time the credential was last sent. Null when it never was. It can trail the last
                # use.
                last_used_at:,
                # The starts of the paths the credential is sent to. Empty when every path is
                # allowed. Null when `read_only` is true.
                path_prefixes:,
                # True when this API cannot update or delete the credential. A person changes it
                # in claude.ai.
                read_only:,
                # Time of the last change to the credential.
                updated_at:,
                type: :bundle_credential
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    allowed_hosts: T::Array[String],
                    auth:
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth::Variants,
                    bundle_id: String,
                    created_at: Time,
                    display_name: String,
                    last_used_at: T.nilable(Time),
                    path_prefixes: T.nilable(T::Array[String]),
                    read_only: T::Boolean,
                    type: Symbol,
                    updated_at: Time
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
