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

      # This workspace isn't ready yet: it's still being connected to its storage. Try
      # again in a few minutes.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :storage_not_ready)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
