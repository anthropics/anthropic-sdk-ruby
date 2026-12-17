# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaMCPToolResultContent
        extend Anthropic::Internal::Type::Union

        discriminator :type

        variant :text, -> { Anthropic::Beta::BetaTextBlock }

        # An image that an MCP tool returned. A `text` block takes the place of an image that is left out.
        variant :image, -> { Anthropic::Beta::BetaMCPToolResultImageBlock }

        module Type
          extend Anthropic::Internal::Type::Enum

          TEXT = :text
          IMAGE = :image

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaTextBlock, Anthropic::Models::Beta::BetaMCPToolResultImageBlock)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaMCPToolResultContent} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaMCPToolResultContent::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Array<Anthropic::Models::Beta::BetaCitationCharLocation, Anthropic::Models::Beta::BetaCitationPageLocation, Anthropic::Models::Beta::BetaCitationContentBlockLocation, Anthropic::Models::Beta::BetaCitationsWebSearchResultLocation, Anthropic::Models::Beta::BetaCitationSearchResultLocation>, nil] :citations Citations supporting the text block.
        #
        #   @option args [String] :text
        #
        #   @option args [Anthropic::Models::Beta::BetaBase64ImageSource] :source The image's media type and base64 data.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaTextBlock, Anthropic::Models::Beta::BetaMCPToolResultImageBlock]
        def self.new(type:, **args)
          case type.to_sym
          when :text
            Anthropic::Beta::BetaTextBlock.new(**args)
          when :image
            Anthropic::Beta::BetaMCPToolResultImageBlock.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaMCPToolResultContent = Beta::BetaMCPToolResultContent
  end
end
