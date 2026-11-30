# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaReportPageTooLargeErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :report_page_too_large]
        required :error_code, const: :report_page_too_large

        # @!method initialize(error_code: :report_page_too_large)
        #   The requested page of the report has more usage than one page can hold. Send a
        #   lower `limit` and page through the rest.
        #
        #   @param error_code [Symbol, :report_page_too_large]
      end
    end

    BetaReportPageTooLargeErrorDetails = Beta::BetaReportPageTooLargeErrorDetails
  end
end
