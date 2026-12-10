# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # A tag value is not a string of 1 to 256 characters with no leading or trailing
      # whitespace, no `anthropic:` prefix in any letter case, and no control,
      # line-break, invisible or blank-looking characters. A project's tags also take
      # `null`, which removes a key's value.
      class BetaInvalidTagValueError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :invalid_tag_value]

        # @return [Anthropic::Models::Beta::BetaInvalidTagValueErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaInvalidTagValueErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
