# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value, so this API does not list its values or add
          # values to it. An owner can switch it to a list in claude.ai's settings.
          class BetaTagKeyNotListError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :tag_key_not_list]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
