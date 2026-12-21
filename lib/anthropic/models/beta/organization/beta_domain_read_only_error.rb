# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The Bundle Domain is read-only.
        class BetaDomainReadOnlyError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :domain_read_only]

          # @return [Anthropic::Models::Beta::Organization::BetaDomainReadOnlyErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
