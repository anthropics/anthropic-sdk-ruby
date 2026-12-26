# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The Bundle holds as many Bundle Domains as it can. Only a create returns this.
        class BetaDomainLimitExceededError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :domain_limit_exceeded]

          # @return [Anthropic::Models::Beta::Organization::BetaDomainLimitExceededErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
