# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagValueNotOnListErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :tag_value_not_on_list]
            required :error_code, const: :tag_value_not_on_list

            # @!method initialize(error_code: :tag_value_not_on_list)
            #   The tag key accepts only its active listed values, or the value the project
            #   already has. Add the value to the list first; an archived value must be made
            #   active again in claude.ai's settings.
            #
            #   @param error_code [Symbol, :tag_value_not_on_list]
          end
        end
      end
    end
  end
end
