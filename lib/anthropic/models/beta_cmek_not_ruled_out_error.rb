# frozen_string_literal: true

module Anthropic
  module Models
    # The request is not supported for an organization that may use customer-managed
    # encryption keys.
    class BetaCMEKNotRuledOutError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :cmek_not_ruled_out]

      # @return [Anthropic::Models::BetaCMEKNotRuledOutErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCMEKNotRuledOutErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
