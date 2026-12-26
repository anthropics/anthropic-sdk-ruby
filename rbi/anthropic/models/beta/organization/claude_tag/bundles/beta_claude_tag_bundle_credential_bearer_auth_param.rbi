# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBearerAuthParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The headers to send, 1 to 16.
              sig do
                returns(
                  T::Array[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam
                  ]
                )
              end
              attr_accessor :headers

              sig { returns(Symbol) }
              attr_accessor :type

              # Send fixed headers. Each replaces a header of the same name that the session
              # sent.
              sig do
                params(
                  headers:
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam::OrHash
                    ],
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The headers to send, 1 to 16.
                headers:,
                type: :bearer
              )
              end

              sig do
                override.returns(
                  {
                    headers:
                      T::Array[
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam
                      ],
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
