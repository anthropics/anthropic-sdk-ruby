# frozen_string_literal: true

module Anthropic
  module Models
    class InferenceGeoRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :inference_geo_required]
      required :error_code, const: :inference_geo_required

      # @!method initialize(error_code: :inference_geo_required)
      #   The request sets no `inference_geo`, and its workspace has no default inference
      #   geo that the request can use. Set `inference_geo` on the request, or set the
      #   workspace's default.
      #
      #   @param error_code [Symbol, :inference_geo_required]
    end
  end
end
