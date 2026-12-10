# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # A key in `tags` does not exactly match the name of one of the organization's tag
          # keys (case-sensitive).
          class BetaUnknownTagKeyError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :unknown_tag_key]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
