# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaMCPToolResultImageBlockParam < Anthropic::Internal::Type::BaseModel
        # @!attribute source
        #   The image's media type and base64 data.
        #
        #   @return [Anthropic::Models::Beta::BetaBase64ImageSource]
        required :source, -> { Anthropic::Beta::BetaBase64ImageSource }

        # @!attribute type
        #
        #   @return [Symbol, :image]
        required :type, const: :image

        # @!attribute transformations
        #   Configures the transformations the server applies to this image before the model
        #   observes it.
        #
        #   @return [Anthropic::Models::Beta::BetaImageTransformationsParam, nil]
        optional :transformations, -> { Anthropic::Beta::BetaImageTransformationsParam }, nil?: true

        # @!method initialize(source:, transformations: nil, type: :image)
        #   An image from an MCP tool's result, sent back from an earlier response.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaMCPToolResultImageBlockParam} for more details.
        #
        #   @param source [Anthropic::Models::Beta::BetaBase64ImageSource] The image's media type and base64 data.
        #
        #   @param transformations [Anthropic::Models::Beta::BetaImageTransformationsParam, nil] Configures the transformations the server applies to this image before the…
        #
        #   @param type [Symbol, :image]
      end
    end

    BetaMCPToolResultImageBlockParam = Beta::BetaMCPToolResultImageBlockParam
  end
end
