# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBearerAuth < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuth,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The headers it sends. Their values are never returned.
              sig do
                returns(
                  T::Array[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader
                  ]
                )
              end
              attr_accessor :headers

              sig { returns(Symbol) }
              attr_accessor :type

              # The credential sends fixed headers.
              sig do
                params(
                  headers:
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader::OrHash
                    ],
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The headers it sends. Their values are never returned.
                headers:,
                type: :bearer
              )
              end

              sig do
                override.returns(
                  {
                    headers:
                      T::Array[
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader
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
