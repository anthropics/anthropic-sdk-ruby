# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value and has reached its limit of different values that
          # are not on its list. Use a value it has had before, use another tag key, or have
          # an owner switch it to a list in claude.ai's settings and add the value to the
          # list.
          class BetaTooManyUnlistedTagValuesError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :too_many_unlisted_tag_values]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
