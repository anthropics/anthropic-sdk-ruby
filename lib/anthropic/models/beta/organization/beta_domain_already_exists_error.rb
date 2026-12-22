# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Another Bundle Domain of the Bundle has the same `match` and `action`.
        class BetaDomainAlreadyExistsError < Anthropic::Errors::ConflictError
          # @!method error_code
          #   @return [Symbol, :domain_already_exists]

          # @return [Anthropic::Models::Beta::Organization::BetaDomainAlreadyExistsErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
