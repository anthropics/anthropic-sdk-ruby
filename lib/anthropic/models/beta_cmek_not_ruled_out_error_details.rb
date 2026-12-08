# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCMEKNotRuledOutErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :cmek_not_ruled_out]
      required :error_code, const: :cmek_not_ruled_out

      # @!method initialize(error_code: :cmek_not_ruled_out)
      #   The request is not supported for an organization that may use customer-managed
      #   encryption keys.
      #
      #   @param error_code [Symbol, :cmek_not_ruled_out]
    end
  end
end
