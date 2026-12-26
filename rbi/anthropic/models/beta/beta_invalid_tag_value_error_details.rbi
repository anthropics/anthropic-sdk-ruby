# typed: strong

module Anthropic
  module Models
    BetaInvalidTagValueErrorDetails = Beta::BetaInvalidTagValueErrorDetails

    module Beta
      class BetaInvalidTagValueErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaInvalidTagValueErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # A tag value is not a string of 1 to 256 characters with no leading or trailing
        # whitespace, no `anthropic:` prefix in any letter case, and no control,
        # line-break, invisible or blank-looking characters. A project's tags also take
        # `null`, which removes a key's value.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :invalid_tag_value)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
