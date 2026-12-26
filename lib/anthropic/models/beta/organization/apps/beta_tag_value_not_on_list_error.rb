# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts only its active listed values, or the value the project
          # already has. Add the value to the list first; an archived value must be made
          # active again in claude.ai's settings.
          class BetaTagValueNotOnListError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :tag_value_not_on_list]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
