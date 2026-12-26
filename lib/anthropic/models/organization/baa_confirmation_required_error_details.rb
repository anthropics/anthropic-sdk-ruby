# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class BAAConfirmationRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :baa_confirmation_required]
        required :error_code, const: :baa_confirmation_required

        # @!method initialize(error_code: :baa_confirmation_required)
        #   The organization has a Business Associate Agreement (BAA), which does not cover
        #   Enterprise Frontier Safeguards, so the request changed nothing. Make the change
        #   in the Claude Console and confirm that no protected health information (PHI)
        #   will be sent to the Workspace.
        #
        #   @param error_code [Symbol, :baa_confirmation_required]
      end
    end
  end
end
