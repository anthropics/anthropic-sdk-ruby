# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialAuthRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :credential_auth_required]
      required :error_code, const: :credential_auth_required

      # @!method initialize(error_code: :credential_auth_required)
      #   The update lets the credential match a request that it did not match before, or
      #   changes a setting in `auth`, and leaves the secret out.
      #
      #   @param error_code [Symbol, :credential_auth_required]
    end
  end
end
