# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization has more connectors than this endpoint can list or, with the
        # `enabled` filter, more connector tool restrictions than it can filter by, and
        # retrying will not help. The message says whether listing without `enabled` will.
        class BetaTooManyConnectorsError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :too_many_connectors]

          # @return [Anthropic::Models::Beta::Organization::BetaTooManyConnectorsErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
