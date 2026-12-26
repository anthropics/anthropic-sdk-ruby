# typed: strong

module Anthropic
  module Models
    class BetaCredentialAuthRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialAuthRequiredErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The update lets the credential match a request that it did not match before, or
      # changes a setting in `auth`, and leaves the secret out.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :credential_auth_required)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
