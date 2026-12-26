# typed: strong

module Anthropic
  module Models
    class InferenceGeoRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::InferenceGeoRequiredErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The request sets no `inference_geo`, and its workspace has no default inference
      # geo that the request can use. Set `inference_geo` on the request, or set the
      # workspace's default.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :inference_geo_required)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
