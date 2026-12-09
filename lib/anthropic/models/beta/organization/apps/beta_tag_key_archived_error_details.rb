# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagKeyArchivedErrorDetails < Anthropic::Internal::Type::BaseModel
            # @!attribute error_code
            #
            #   @return [Symbol, :tag_key_archived]
            required :error_code, const: :tag_key_archived

            # @!method initialize(error_code: :tag_key_archived)
            #   The tag key is archived. Values cannot be added to it, and a project's value for
            #   it can only be removed or sent back unchanged.
            #
            #   @param error_code [Symbol, :tag_key_archived]
          end
        end
      end
    end
  end
end
