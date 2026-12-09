# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # The Compliance API can't be disabled because the organization has a feature that
      # requires it. The error message says which feature. For help, contact Anthropic
      # support.
      class ComplianceAPIInUseError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :compliance_api_in_use]

        # @return [Anthropic::Models::Organization::ComplianceAPIInUseErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Organization::ComplianceAPIInUseErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
