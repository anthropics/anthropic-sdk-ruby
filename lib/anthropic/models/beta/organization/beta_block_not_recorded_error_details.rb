# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBlockNotRecordedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :block_not_recorded]
          required :error_code, const: :block_not_recorded

          # @!method initialize(error_code: :block_not_recorded)
          #   The members waiting on the connector were denied, but the Connector Request
          #   Block could not be recorded. Repeat the request to finish.
          #
          #   @param error_code [Symbol, :block_not_recorded]
        end
      end
    end
  end
end
