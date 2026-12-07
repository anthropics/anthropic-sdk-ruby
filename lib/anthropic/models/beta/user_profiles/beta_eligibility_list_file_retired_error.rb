# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # The version's file has been retired. List the versions again and download the
        # newest.
        class BetaEligibilityListFileRetiredError < Anthropic::Errors::NotFoundError
          # @!method error_code
          #   @return [Symbol, :eligibility_list_file_retired]

          # @return [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
