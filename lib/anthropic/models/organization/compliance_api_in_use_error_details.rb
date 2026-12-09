# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class ComplianceAPIInUseErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :compliance_api_in_use]
        required :error_code, const: :compliance_api_in_use

        # @!method initialize(error_code: :compliance_api_in_use)
        #   The Compliance API can't be disabled because the organization has a feature that
        #   requires it. The error message says which feature. For help, contact Anthropic
        #   support.
        #
        #   @param error_code [Symbol, :compliance_api_in_use]
      end
    end
  end
end
