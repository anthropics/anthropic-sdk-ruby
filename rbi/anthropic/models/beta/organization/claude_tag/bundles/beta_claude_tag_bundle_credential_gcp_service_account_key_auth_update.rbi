# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate,
                    Anthropic::Internal::AnyHash
                  )
                end

              sig { returns(Symbol) }
              attr_accessor :type

              # The JSON key file of a Google Cloud service account. Required when the update
              # changes another field of `auth` or lets the credential match requests that it
              # did not match before. Never returned.
              sig { returns(T.nilable(String)) }
              attr_reader :key

              sig { params(key: String).void }
              attr_writer :key

              # One or more OAuth scopes, separated by spaces.
              sig { returns(T.nilable(String)) }
              attr_reader :scope

              sig { params(scope: String).void }
              attr_writer :scope

              # The email address of the Google Workspace user to act as. Null acts as the
              # service account.
              sig { returns(T.nilable(String)) }
              attr_accessor :subject

              # Send an access token that Claude Tag gets with a Google Cloud service-account
              # key. A field left out is unchanged.
              sig do
                params(
                  key: String,
                  scope: String,
                  subject: T.nilable(String),
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The JSON key file of a Google Cloud service account. Required when the update
                # changes another field of `auth` or lets the credential match requests that it
                # did not match before. Never returned.
                key: nil,
                # One or more OAuth scopes, separated by spaces.
                scope: nil,
                # The email address of the Google Workspace user to act as. Null acts as the
                # service account.
                subject: nil,
                type: :gcp_service_account_key
              )
              end

              sig do
                override.returns(
                  {
                    type: Symbol,
                    key: String,
                    scope: String,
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
