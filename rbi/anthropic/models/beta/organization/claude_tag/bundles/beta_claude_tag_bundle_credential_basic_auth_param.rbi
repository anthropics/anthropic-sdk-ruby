# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBasicAuthParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The password, up to 8,192 bytes. It can be empty. Never returned.
              sig { returns(String) }
              attr_accessor :password

              sig { returns(Symbol) }
              attr_accessor :type

              # The username, 1 to 512 bytes. Never returned.
              sig { returns(String) }
              attr_accessor :username

              # Send a username and password by HTTP Basic authentication.
              sig do
                params(
                  password: String,
                  username: String,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The password, up to 8,192 bytes. It can be empty. Never returned.
                password:,
                # The username, 1 to 512 bytes. Never returned.
                username:,
                type: :basic
              )
              end

              sig do
                override.returns(
                  { password: String, type: Symbol, username: String }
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
