# typed: strong

module Anthropic
  module Models
    class BetaIPNotInAllowedRangeErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaIPNotInAllowedRangeErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The organization's IP allowlist is enforced, and the request came from an
      # address outside it or from an unknown address.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :ip_not_in_allowed_range)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
