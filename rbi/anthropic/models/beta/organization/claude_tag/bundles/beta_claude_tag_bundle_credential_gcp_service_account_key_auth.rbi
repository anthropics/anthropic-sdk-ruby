# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The scope of its access tokens.
              sig { returns(String) }
              attr_accessor :scope

              # The email address of the Google Workspace user it acts as. Null when it acts as
              # the service account.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              sig { returns(Symbol) }
              attr_accessor :type

              # An access token that Claude Tag gets with a Google Cloud service-account key.
              sig do
                params(
                  scope: String,
                  subject: T.nilable(String),
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The scope of its access tokens.
                scope:,
                # The email address of the Google Workspace user it acts as. Null when it acts as
                # the service account.
                subject:,
                type: :gcp_service_account_key
              )
              end

              sig do
                override.returns(
                  { scope: String, subject: T.nilable(String), type: Symbol }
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
