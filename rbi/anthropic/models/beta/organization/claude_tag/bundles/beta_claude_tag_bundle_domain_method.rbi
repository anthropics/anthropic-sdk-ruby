# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # An HTTP method.
            module BetaClaudeTagBundleDomainMethod
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              GET =
                T.let(
                  :GET,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              HEAD =
                T.let(
                  :HEAD,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              POST =
                T.let(
                  :POST,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              PUT =
                T.let(
                  :PUT,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              PATCH =
                T.let(
                  :PATCH,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              DELETE =
                T.let(
                  :DELETE,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )
              OPTIONS =
                T.let(
                  :OPTIONS,
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end
      end
    end
  end
end
