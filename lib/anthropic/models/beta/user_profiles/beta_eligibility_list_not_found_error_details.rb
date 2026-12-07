# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListNotFoundErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :eligibility_list_not_found]
          required :error_code, const: :eligibility_list_not_found

          # @!method initialize(error_code: :eligibility_list_not_found)
          #   No version of an eligibility list that the organization can read has this ID.
          #
          #   @param error_code [Symbol, :eligibility_list_not_found]
        end
      end
    end
  end
end
