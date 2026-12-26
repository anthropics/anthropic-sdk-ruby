# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds an entry, and the request or the Bundle would hold more than the
        # limit.
        class BetaRepositoryLimitExceededError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :repository_limit_exceeded]

          # @return [Anthropic::Models::Beta::Organization::BetaRepositoryLimitExceededErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaRepositoryLimitExceededErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
