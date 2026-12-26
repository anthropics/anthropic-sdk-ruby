# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaMCPToolResultImageBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute source
        #   The image's media type and base64 data.
        #
        #   @return [Anthropic::Models::Beta::BetaBase64ImageSource]
        required :source, -> { Anthropic::Beta::BetaBase64ImageSource }

        # @!attribute type
        #
        #   @return [Symbol, :image]
        required :type, const: :image

        # @!method initialize(source:, type: :image)
        #   An image that an MCP tool returned. A `text` block takes the place of an image
        #   that is left out.
        #
        #   @param source [Anthropic::Models::Beta::BetaBase64ImageSource] The image's media type and base64 data.
        #
        #   @param type [Symbol, :image]
      end
    end

    BetaMCPToolResultImageBlock = Beta::BetaMCPToolResultImageBlock
  end
end
