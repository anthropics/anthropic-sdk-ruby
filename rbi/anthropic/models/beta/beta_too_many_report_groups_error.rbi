# typed: strong

module Anthropic
  module Models
    module Beta
      # A day in the report has usage in more groups than the report can return. The
      # error message names the endpoint to use instead.
      class BetaTooManyReportGroupsError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Beta::BetaTooManyReportGroupsErrorDetails) }
        def details
        end
      end
    end
  end
end
