# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagKeyNotListErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :tag_key_not_list]
            required :error_code, const: :tag_key_not_list

            # @!method initialize(error_code: :tag_key_not_list)
            #   The tag key accepts any value, so this API does not list its values or add
            #   values to it. An owner can switch it to a list in claude.ai's settings.
            #
            #   @param error_code [Symbol, :tag_key_not_list]
          end
        end
      end
    end
  end
end
