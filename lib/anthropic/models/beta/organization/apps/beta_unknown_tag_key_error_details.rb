# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaUnknownTagKeyErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :unknown_tag_key]
            required :error_code, const: :unknown_tag_key

            # @!method initialize(error_code: :unknown_tag_key)
            #   A key in `tags` does not exactly match the name of one of the organization's tag
            #   keys (case-sensitive).
            #
            #   @param error_code [Symbol, :unknown_tag_key]
          end
        end
      end
    end
  end
end
