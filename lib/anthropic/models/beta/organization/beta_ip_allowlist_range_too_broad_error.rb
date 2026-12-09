# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # A range the request adds is broader than the API accepts.
        class BetaIPAllowlistRangeTooBroadError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_range_too_broad]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
