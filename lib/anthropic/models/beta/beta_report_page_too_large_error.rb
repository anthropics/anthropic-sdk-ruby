# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # The requested page of the report has more usage than one page can hold. Send a
      # lower `limit` and page through the rest.
      class BetaReportPageTooLargeError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :report_page_too_large]

        # @return [Anthropic::Models::Beta::BetaReportPageTooLargeErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaReportPageTooLargeErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
