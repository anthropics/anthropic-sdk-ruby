# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # No version of an eligibility list that the organization can read has this ID.
        class BetaEligibilityListNotFoundError < Anthropic::Errors::NotFoundError
          # @!method error_code
          #   @return [Symbol, :eligibility_list_not_found]

          # @return [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
