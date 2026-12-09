# frozen_string_literal: true

module Anthropic
  module Models
    # The request is not supported for an organization that uses customer-managed
    # encryption keys.
    class BetaCMEKOperationUnsupportedError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :cmek_operation_unsupported]

      # @return [Anthropic::Models::BetaCMEKOperationUnsupportedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCMEKOperationUnsupportedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
