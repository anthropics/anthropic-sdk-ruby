# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagValueArchivedErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :tag_value_archived]
            required :error_code, const: :tag_value_archived

            # @!method initialize(error_code: :tag_value_archived)
            #   The tag key accepts any value except the archived values on its list, and this
            #   is one of them, so only a project that already has it can keep it. Use another
            #   value.
            #
            #   @param error_code [Symbol, :tag_value_archived]
          end
        end
      end
    end
  end
end
