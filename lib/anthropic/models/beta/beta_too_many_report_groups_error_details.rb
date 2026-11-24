# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaTooManyReportGroupsErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :too_many_report_groups]
        required :error_code, const: :too_many_report_groups

        # @!method initialize(error_code: :too_many_report_groups)
        #   A day in the report has usage in more groups than the report can return. The
        #   error message names the endpoint to use instead.
        #
        #   @param error_code [Symbol, :too_many_report_groups]
      end
    end

    BetaTooManyReportGroupsErrorDetails = Beta::BetaTooManyReportGroupsErrorDetails
  end
end
