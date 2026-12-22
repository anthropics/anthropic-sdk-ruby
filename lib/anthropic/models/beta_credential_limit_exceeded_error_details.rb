# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :credential_limit_exceeded]
      required :error_code, const: :credential_limit_exceeded

      # @!method initialize(error_code: :credential_limit_exceeded)
      #   The Bundle holds as many credentials as it can. Only a create returns this.
      #
      #   @param error_code [Symbol, :credential_limit_exceeded]
    end
  end
end
