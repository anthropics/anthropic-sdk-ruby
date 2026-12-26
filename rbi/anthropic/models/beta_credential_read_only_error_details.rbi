# typed: strong

module Anthropic
  module Models
    class BetaCredentialReadOnlyErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialReadOnlyErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The credential is read-only: it is changed in claude.ai.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :credential_read_only)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
