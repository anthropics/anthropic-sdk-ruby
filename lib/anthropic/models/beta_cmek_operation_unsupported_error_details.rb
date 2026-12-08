# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCMEKOperationUnsupportedErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :cmek_operation_unsupported]
      required :error_code, const: :cmek_operation_unsupported

      # @!method initialize(error_code: :cmek_operation_unsupported)
      #   The request is not supported for an organization that uses customer-managed
      #   encryption keys.
      #
      #   @param error_code [Symbol, :cmek_operation_unsupported]
    end
  end
end
