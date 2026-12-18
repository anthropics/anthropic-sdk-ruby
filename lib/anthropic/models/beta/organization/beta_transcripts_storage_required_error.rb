# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The request would leave the Workspace with `inference_data_privacy.human_review`
        # disabled and `inference_data_privacy.transcripts_storage` not set to External
        # Storage. With human review disabled, the organization reviews its own flagged
        # requests, and for this Workspace it can receive them only in that storage.
        class BetaTranscriptsStorageRequiredError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :transcripts_storage_required]

          # @return [Anthropic::Models::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
