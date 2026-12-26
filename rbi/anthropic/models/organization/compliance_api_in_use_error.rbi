# typed: strong

module Anthropic
  module Models
    module Organization
      # The Compliance API can't be disabled because the organization has a feature that
      # requires it. The error message says which feature. For help, contact Anthropic
      # support.
      class ComplianceAPIInUseError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Organization::ComplianceAPIInUseErrorDetails) }
        def details
        end
      end
    end
  end
end
