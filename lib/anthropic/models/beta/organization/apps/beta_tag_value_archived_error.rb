# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value except the archived values on its list, and this
          # is one of them, so only a project that already has it can keep it. Use another
          # value.
          class BetaTagValueArchivedError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :tag_value_archived]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
