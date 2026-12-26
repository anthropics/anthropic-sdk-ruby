# typed: strong

module Anthropic
  module Models
    class StorageNotReadyErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::StorageNotReadyErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # This workspace's storage isn't ready. Try again in a minute. If it still isn't
      # ready after 10 minutes, check its status under Storage destinations in the
      # Claude Console, then contact your Anthropic account team.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :storage_not_ready)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
