# typed: strong

module Anthropic
  module Models
    class BetaCredentialHostRestrictedErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaCredentialHostRestrictedErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The organization has a network rule that blocks requests to a host in the
      # request or requires approval for them.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :credential_host_restricted)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
