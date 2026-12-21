# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The JSON key file of a Google Cloud service account. Never returned.
              sig { returns(String) }
              attr_accessor :key

              # One or more OAuth scopes, separated by spaces.
              sig { returns(String) }
              attr_accessor :scope

              sig { returns(Symbol) }
              attr_accessor :type

              # The email address of the Google Workspace user to act as. Null acts as the
              # service account.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              # Send an access token that Claude Tag gets with a Google Cloud service-account
              # key.
              sig do
                params(
                  key: String,
                  scope: String,
                  subject: T.nilable(String),
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The JSON key file of a Google Cloud service account. Never returned.
                key:,
                # One or more OAuth scopes, separated by spaces.
                scope:,
                # The email address of the Google Workspace user to act as. Null acts as the
                # service account.
                subject: nil,
                type: :gcp_service_account_key
              )
              end

              sig do
                override.returns(
                  {
                    key: String,
                    scope: String,
                    type: Symbol,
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
