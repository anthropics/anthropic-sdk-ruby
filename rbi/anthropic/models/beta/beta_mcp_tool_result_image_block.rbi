# typed: strong

module Anthropic
  module Models
    BetaMCPToolResultImageBlock = Beta::BetaMCPToolResultImageBlock

    module Beta
      class BetaMCPToolResultImageBlock < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaMCPToolResultImageBlock,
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

        # An image that an MCP tool returned. A `text` block takes the place of an image
        # that is left out.
        sig do
          params(
            source: Anthropic::Beta::BetaBase64ImageSource::OrHash,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The image's media type and base64 data.
          source:,
          type: :image
        )
        end

        sig do
          override.returns(
            { source: Anthropic::Beta::BetaBase64ImageSource, type: Symbol }
          )
        end
        def to_hash
        end
      end
    end
  end
end
