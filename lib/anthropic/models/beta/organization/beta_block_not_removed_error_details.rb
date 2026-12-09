# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBlockNotRemovedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :block_not_removed]
          required :error_code, const: :block_not_removed

          # @!method initialize(error_code: :block_not_removed)
          #   The connector was enabled and the Connector Request approved, but its Connector
          #   Request Block could not be removed. Repeat the request, or delete the block, to
          #   finish.
          #
          #   @param error_code [Symbol, :block_not_removed]
        end
      end
    end
  end
end
