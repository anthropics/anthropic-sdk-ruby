# typed: strong

module Anthropic
  module Models
    class BetaCredentialAlreadyExistsErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialAlreadyExistsErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      # That credential's identifier, starting with `apc_`.
      sig { returns(String) }
      attr_accessor :credential_id

      sig { returns(Symbol) }
      attr_accessor :error_code

      # Another credential of the Bundle has the same `allowed_hosts` and
      # `path_prefixes`.
      sig do
        params(credential_id: String, error_code: Symbol).returns(
          T.attached_class
        )
      end
      def self.new(
        # That credential's identifier, starting with `apc_`.
        credential_id:,
        error_code: :credential_already_exists
      )
      end

      sig { override.returns({ credential_id: String, error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
