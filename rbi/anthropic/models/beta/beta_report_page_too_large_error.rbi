# typed: strong

module Anthropic
  module Models
    module Beta
      # The requested page of the report has more usage than one page can hold. Send a
      # lower `limit` and page through the rest.
      class BetaReportPageTooLargeError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Beta::BetaReportPageTooLargeErrorDetails) }
        def details
        end
      end
    end
  end
end
