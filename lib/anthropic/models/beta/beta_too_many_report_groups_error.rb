# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # A day in the report has usage in more groups than the report can return. The
      # error message names the endpoint to use instead.
      class BetaTooManyReportGroupsError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :too_many_report_groups]

        # @return [Anthropic::Models::Beta::BetaTooManyReportGroupsErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaTooManyReportGroupsErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
