# typed: strong

module Anthropic
  module Models
    module Beta
      # A tag value is not a string of 1 to 256 characters with no leading or trailing
      # whitespace, no `anthropic:` prefix in any letter case, and no control,
      # line-break, invisible or blank-looking characters. A project's tags also take
      # `null`, which removes a key's value.
      class BetaInvalidTagValueError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Beta::BetaInvalidTagValueErrorDetails) }
        def details
        end
      end
    end
  end
end
