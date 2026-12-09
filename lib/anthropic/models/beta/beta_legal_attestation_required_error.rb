# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # The organization must accept legal terms each time it enables a connector, which
      # only a signed-in owner can do, so the connector cannot be enabled through this
      # API. An owner who enables it in claude.ai approves the Connector Request.
      class BetaLegalAttestationRequiredError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :legal_attestation_required]

        # @return [Anthropic::Models::Beta::BetaLegalAttestationRequiredErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
