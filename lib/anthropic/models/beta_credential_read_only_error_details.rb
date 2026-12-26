# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialReadOnlyErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :credential_read_only]
      required :error_code, const: :credential_read_only

      # @!method initialize(error_code: :credential_read_only)
      #   The credential is read-only: it is changed in claude.ai.
      #
      #   @param error_code [Symbol, :credential_read_only]
    end
  end
end
