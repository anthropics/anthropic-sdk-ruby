# frozen_string_literal: true

module Anthropic
  module Models
    # The request sets no `inference_geo`, and its workspace has no default inference
    # geo that the request can use. Set `inference_geo` on the request, or set the
    # workspace's default.
    class InferenceGeoRequiredError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :inference_geo_required]

      # @return [Anthropic::Models::InferenceGeoRequiredErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::InferenceGeoRequiredErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
