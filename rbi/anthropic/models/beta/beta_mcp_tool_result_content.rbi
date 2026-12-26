# typed: strong

module Anthropic
  module Models
    BetaMCPToolResultContent = Beta::BetaMCPToolResultContent

    module Beta
      module BetaMCPToolResultContent
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaTextBlock,
              Anthropic::Beta::BetaMCPToolResultImageBlock
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaMCPToolResultContent::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TEXT =
            T.let(
              :text,
              Anthropic::Beta::BetaMCPToolResultContent::Type::TaggedSymbol
            )
          IMAGE =
            T.let(
              :image,
              Anthropic::Beta::BetaMCPToolResultContent::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaMCPToolResultContent::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaMCPToolResultContent::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Beta::BetaMCPToolResultContent::Type::OrSymbol,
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
            source: Anthropic::Beta::BetaBase64ImageSource::OrHash
          ).returns(Anthropic::Beta::BetaMCPToolResultContent::Variants)
        end
        def self.new(
          type:,
          # Citations supporting the text block.
          #
          # The type of citation returned will depend on the type of document being cited.
          # Citing a PDF results in `page_location`, plain text results in `char_location`,
          # and content document results in `content_block_location`.
          citations: nil,
          text: nil,
          # The image's media type and base64 data.
          source: nil
        )
        end
      end
    end
  end
end
