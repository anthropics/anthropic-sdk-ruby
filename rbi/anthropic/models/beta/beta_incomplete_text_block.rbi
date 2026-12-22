# typed: strong

module Anthropic
  module Models
    BetaIncompleteTextBlock = Beta::BetaIncompleteTextBlock

    module Beta
      class BetaIncompleteTextBlock < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaIncompleteTextBlock,
              Anthropic::Internal::AnyHash
            )
          end

        sig do
          returns(
            T.nilable(T::Array[Anthropic::Beta::BetaTextCitation::Variants])
          )
        end
        attr_accessor :citations

        sig { returns(String) }
        attr_accessor :text

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            citations:
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaCitationCharLocation::OrHash,
                    Anthropic::Beta::BetaCitationPageLocation::OrHash,
                    Anthropic::Beta::BetaCitationContentBlockLocation::OrHash,
                    Anthropic::Beta::BetaCitationsWebSearchResultLocation::OrHash,
                    Anthropic::Beta::BetaCitationSearchResultLocation::OrHash
                  )
                ]
              ),
            text: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(citations:, text:, type: :incomplete_text)
        end

        sig do
          override.returns(
            {
              citations:
                T.nilable(
                  T::Array[Anthropic::Beta::BetaTextCitation::Variants]
                ),
              text: String,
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
