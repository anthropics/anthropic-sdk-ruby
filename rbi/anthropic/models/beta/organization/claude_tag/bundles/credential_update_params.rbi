# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class CredentialUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::CredentialUpdateParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle's identifier, starting with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # The credential's identifier, starting with `apc_`.
              sig { returns(String) }
              attr_accessor :credential_id

              # The hosts to send the credential to, as the whole list. 1 to 100 entries. An
              # entry is a hostname, or `*.` followed by a domain.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :allowed_hosts

              sig { params(allowed_hosts: T::Array[String]).void }
              attr_writer :allowed_hosts

              # How the credential authenticates. Its `type` must match the credential's. For
              # `bearer` and `basic`, it replaces the whole object. For
              # `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is
              # unchanged.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate
                    )
                  )
                )
              end
              attr_reader :auth

              sig do
                params(
                  auth:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate::OrHash
                    )
                ).void
              end
              attr_writer :auth

              # A single-line name, up to 255 characters.
              sig { returns(T.nilable(String)) }
              attr_reader :display_name

              sig { params(display_name: String).void }
              attr_writer :display_name

              # The starts of the paths to send the credential to, as the whole list. Up to 8
              # entries of up to 128 bytes, each starting with `/`. Null or an empty list allows
              # every path.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :path_prefixes

              # This endpoint is in beta: requests must send
              # `experimental-claude-tag-2026-10-21` in this header.
              sig do
                returns(
                  T.nilable(
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                  )
                )
              end
              attr_reader :betas

              sig do
                params(
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                ).void
              end
              attr_writer :betas

              sig do
                params(
                  bundle_id: String,
                  credential_id: String,
                  allowed_hosts: T::Array[String],
                  auth:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate::OrHash
                    ),
                  display_name: String,
                  path_prefixes: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # The credential's identifier, starting with `apc_`.
                credential_id:,
                # The hosts to send the credential to, as the whole list. 1 to 100 entries. An
                # entry is a hostname, or `*.` followed by a domain.
                allowed_hosts: nil,
                # How the credential authenticates. Its `type` must match the credential's. For
                # `bearer` and `basic`, it replaces the whole object. For
                # `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is
                # unchanged.
                auth: nil,
                # A single-line name, up to 255 characters.
                display_name: nil,
                # The starts of the paths to send the credential to, as the whole list. Up to 8
                # entries of up to 128 bytes, each starting with `/`. Null or an empty list allows
                # every path.
                path_prefixes: nil,
                # This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              sig do
                override.returns(
                  {
                    bundle_id: String,
                    credential_id: String,
                    allowed_hosts: T::Array[String],
                    auth:
                      T.any(
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam,
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam,
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate,
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate
                      ),
                    display_name: String,
                    path_prefixes: T.nilable(T::Array[String]),
                    betas:
                      T::Array[
                        T.any(Anthropic::AnthropicBeta::OrSymbol, String)
                      ],
                    request_options: Anthropic::RequestOptions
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
