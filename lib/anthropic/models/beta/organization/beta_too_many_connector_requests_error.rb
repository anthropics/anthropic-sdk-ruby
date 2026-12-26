# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # There are more connector requests than this endpoint can read in one call, and
        # retrying will not help. The message says which filter, if any, narrows the call.
        class BetaTooManyConnectorRequestsError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :too_many_connector_requests]

          # @return [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
