# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key is archived. Values cannot be added to it, and a project's value for
          # it can only be removed or sent back unchanged.
          class BetaTagKeyArchivedError < Anthropic::Errors::BadRequestError
            # @!method error_code
            #   @return [Symbol, :tag_key_archived]

            # @return [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails]
            def details
              Anthropic::Internal::Type::Converter.coerce(
                Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails,
                Anthropic::Internal::Util.dig(body, [:error, :details])
              )
            end
          end
        end
      end
    end
  end
end
