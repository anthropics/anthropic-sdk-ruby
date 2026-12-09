# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key already has the maximum number of active values on its list. Archive
          # values in claude.ai's settings first.
          class BetaTooManyListedTagValuesError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :too_many_listed_tag_values]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
