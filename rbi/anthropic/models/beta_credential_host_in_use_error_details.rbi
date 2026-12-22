# typed: strong

module Anthropic
  module Models
    class BetaCredentialHostInUseErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialHostInUseErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      # That credential's identifier, starting with `apc_`.
      sig { returns(String) }
      attr_accessor :credential_id

      sig { returns(Symbol) }
      attr_accessor :error_code

      # `allowed_hosts` covers a host that a read-only credential of the Bundle also
      # covers.
      sig do
        params(credential_id: String, error_code: Symbol).returns(
          T.attached_class
        )
      end
      def self.new(
        # That credential's identifier, starting with `apc_`.
        credential_id:,
        error_code: :credential_host_in_use
      )
      end

      sig { override.returns({ credential_id: String, error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
