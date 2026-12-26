# typed: strong

module Anthropic
  module Models
    class BetaCredentialLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialLimitExceededErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The Bundle holds as many credentials as it can. Only a create returns this.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :credential_limit_exceeded)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
