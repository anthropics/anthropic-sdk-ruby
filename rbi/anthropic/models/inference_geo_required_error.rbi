# typed: strong

module Anthropic
  module Models
    # The request sets no `inference_geo`, and its workspace has no default inference
    # geo that the request can use. Set `inference_geo` on the request, or set the
    # workspace's default.
    class InferenceGeoRequiredError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::InferenceGeoRequiredErrorDetails) }
      def details
      end
    end
  end
end
