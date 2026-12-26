# typed: strong

module Anthropic
  module Models
    module Organization
      # The organization has a Business Associate Agreement (BAA), which does not cover
      # Enterprise Frontier Safeguards, so the request changed nothing. Make the change
      # in the Claude Console and confirm that no protected health information (PHI)
      # will be sent to the Workspace.
      class BAAConfirmationRequiredError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Organization::BAAConfirmationRequiredErrorDetails)
        end
        def details
        end
      end
    end
  end
end
