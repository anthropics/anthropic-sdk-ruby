# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # The organization has a Business Associate Agreement (BAA), which does not cover
      # Enterprise Frontier Safeguards, so the request changed nothing. Make the change
      # in the Claude Console and confirm that no protected health information (PHI)
      # will be sent to the Workspace.
      class BAAConfirmationRequiredError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :baa_confirmation_required]

        # @return [Anthropic::Models::Organization::BAAConfirmationRequiredErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Organization::BAAConfirmationRequiredErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
