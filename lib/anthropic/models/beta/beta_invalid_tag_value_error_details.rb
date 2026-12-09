# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaInvalidTagValueErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :invalid_tag_value]
        required :error_code, const: :invalid_tag_value

        # @!method initialize(error_code: :invalid_tag_value)
        #   A tag value is not a string of 1 to 256 characters with no leading or trailing
        #   whitespace, no `anthropic:` prefix in any letter case, and no control,
        #   line-break, invisible or blank-looking characters. A project's tags also take
        #   `null`, which removes a key's value.
        #
        #   @param error_code [Symbol, :invalid_tag_value]
      end
    end

    BetaInvalidTagValueErrorDetails = Beta::BetaInvalidTagValueErrorDetails
  end
end
