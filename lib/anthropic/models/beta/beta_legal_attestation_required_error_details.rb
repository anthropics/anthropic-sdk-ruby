# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaLegalAttestationRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :legal_attestation_required]
        required :error_code, const: :legal_attestation_required

        # @!method initialize(error_code: :legal_attestation_required)
        #   The organization must accept legal terms each time it enables a connector, which
        #   only a signed-in owner can do, so the connector cannot be enabled through this
        #   API. An owner who enables it in claude.ai approves the Connector Request.
        #
        #   @param error_code [Symbol, :legal_attestation_required]
      end
    end

    BetaLegalAttestationRequiredErrorDetails = Beta::BetaLegalAttestationRequiredErrorDetails
  end
end
