# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The request adds and removes more ranges than one request can. Make the change
        # over several requests.
        class BetaIPAllowlistTooManyChangesError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_too_many_changes]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
