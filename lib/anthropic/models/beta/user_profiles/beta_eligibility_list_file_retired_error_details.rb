# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListFileRetiredErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :eligibility_list_file_retired]
          required :error_code, const: :eligibility_list_file_retired

          # @!method initialize(error_code: :eligibility_list_file_retired)
          #   The version's file has been retired. List the versions again and download the
          #   newest.
          #
          #   @param error_code [Symbol, :eligibility_list_file_retired]
        end
      end
    end
  end
end
