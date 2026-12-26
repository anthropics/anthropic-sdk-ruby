# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTooManyUnlistedTagValuesErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :too_many_unlisted_tag_values]
            required :error_code, const: :too_many_unlisted_tag_values

            # @!method initialize(error_code: :too_many_unlisted_tag_values)
            #   The tag key accepts any value and has reached its limit of different values that
            #   are not on its list. Use a value it has had before, use another tag key, or have
            #   an owner switch it to a list in claude.ai's settings and add the value to the
            #   list.
            #
            #   @param error_code [Symbol, :too_many_unlisted_tag_values]
          end
        end
      end
    end
  end
end
