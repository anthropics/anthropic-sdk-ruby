# typed: strong

module Anthropic
  module Models
    class BetaCMEKOperationUnsupportedErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCMEKOperationUnsupportedErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The request is not supported for an organization that uses customer-managed
      # encryption keys.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :cmek_operation_unsupported)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
