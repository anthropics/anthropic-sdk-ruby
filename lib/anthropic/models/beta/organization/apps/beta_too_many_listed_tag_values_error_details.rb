# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTooManyListedTagValuesErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :too_many_listed_tag_values]
            required :error_code, const: :too_many_listed_tag_values

            # @!method initialize(error_code: :too_many_listed_tag_values)
            #   The tag key already has the maximum number of active values on its list. Archive
            #   values in claude.ai's settings first.
            #
            #   @param error_code [Symbol, :too_many_listed_tag_values]
          end
        end
      end
    end
  end
end
