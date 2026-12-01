# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockImageBlock < Anthropic::Internal::Type::BaseModel
            # @!attribute source
            #   The source of the image data.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64ImageSource]
            required :source, -> { Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource }

            # @!attribute type
            #
            #   @return [Symbol, :image]
            required :type, const: :image

            # @!method initialize(source:, type: :image)
            #   Image content, specified directly as base64 data. Amazon Bedrock does not take
            #   an image by URL or by file ID.
            #
            #   @param source [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64ImageSource] The source of the image data.
            #
            #   @param type [Symbol, :image]
          end
        end
      end
    end
  end
end
