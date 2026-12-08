# typed: strong

module Anthropic
  module Models
    class BetaRemoteSessionsNotEnabledErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaRemoteSessionsNotEnabledErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # Remote sessions are not enabled for the organization.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :remote_sessions_not_enabled)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
