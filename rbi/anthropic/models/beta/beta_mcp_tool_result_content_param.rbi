# typed: strong

module Anthropic
  module Models
    BetaMCPToolResultContentParam = Beta::BetaMCPToolResultContentParam

    module Beta
      module BetaMCPToolResultContentParam
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaTextBlockParam,
              Anthropic::Beta::BetaMCPToolResultImageBlockParam
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaMCPToolResultContentParam::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TEXT =
            T.let(
              :text,
              Anthropic::Beta::BetaMCPToolResultContentParam::Type::TaggedSymbol
            )
          IMAGE =
            T.let(
              :image,
              Anthropic::Beta::BetaMCPToolResultContentParam::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaMCPToolResultContentParam::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaMCPToolResultContentParam::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Beta::BetaMCPToolResultContentParam::Type::OrSymbol,
            text: String,
            cache_control:
              T.nilable(Anthropic::Beta::BetaCacheControlEphemeral::OrHash),
            citations:
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaCitationCharLocationParam::OrHash,
                    Anthropic::Beta::BetaCitationPageLocationParam::OrHash,
                    Anthropic::Beta::BetaCitationContentBlockLocationParam::OrHash,
                    Anthropic::Beta::BetaCitationWebSearchResultLocationParam::OrHash,
                    Anthropic::Beta::BetaCitationSearchResultLocationParam::OrHash
                  )
                ]
              ),
            source: Anthropic::Beta::BetaBase64ImageSource::OrHash,
            transformations:
              T.nilable(Anthropic::Beta::BetaImageTransformationsParam::OrHash)
          ).returns(Anthropic::Beta::BetaMCPToolResultContentParam::Variants)
        end
        def self.new(
          type:,
          text: nil,
          # Create a cache control breakpoint at this content block.
          cache_control: nil,
          citations: nil,
          # The image's media type and base64 data.
          source: nil,
          # Configures the transformations the server applies to this image before the model
          # observes it.
          transformations: nil
        )
        end
      end
    end
  end
end
