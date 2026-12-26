# typed: strong

module Anthropic
  module Models
    BetaMCPToolResultImageBlockParam = Beta::BetaMCPToolResultImageBlockParam

    module Beta
      class BetaMCPToolResultImageBlockParam < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaMCPToolResultImageBlockParam,
              Anthropic::Internal::AnyHash
            )
          end

        # The image's media type and base64 data.
        sig { returns(Anthropic::Beta::BetaBase64ImageSource) }
        attr_reader :source

        sig do
          params(source: Anthropic::Beta::BetaBase64ImageSource::OrHash).void
        end
        attr_writer :source

        sig { returns(Symbol) }
        attr_accessor :type

        # Configures the transformations the server applies to this image before the model
        # observes it.
        sig do
          returns(T.nilable(Anthropic::Beta::BetaImageTransformationsParam))
        end
        attr_reader :transformations

        sig do
          params(
            transformations:
              T.nilable(Anthropic::Beta::BetaImageTransformationsParam::OrHash)
          ).void
        end
        attr_writer :transformations

        # An image from an MCP tool's result, sent back from an earlier response.
        sig do
          params(
            source: Anthropic::Beta::BetaBase64ImageSource::OrHash,
            transformations:
              T.nilable(Anthropic::Beta::BetaImageTransformationsParam::OrHash),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The image's media type and base64 data.
          source:,
          # Configures the transformations the server applies to this image before the model
          # observes it.
          transformations: nil,
          type: :image
        )
        end

        sig do
          override.returns(
            {
              source: Anthropic::Beta::BetaBase64ImageSource,
              type: Symbol,
              transformations:
                T.nilable(Anthropic::Beta::BetaImageTransformationsParam)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
