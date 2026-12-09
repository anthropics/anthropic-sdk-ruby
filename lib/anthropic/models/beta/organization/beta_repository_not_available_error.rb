# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry names nothing available to the organization.
        class BetaRepositoryNotAvailableError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :repository_not_available]

          # @return [Anthropic::Models::Beta::Organization::BetaRepositoryNotAvailableErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaRepositoryNotAvailableErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
