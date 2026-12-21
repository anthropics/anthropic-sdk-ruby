# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialHostNotAllowedErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :credential_host_not_allowed]
      required :error_code, const: :credential_host_not_allowed

      # @!method initialize(error_code: :credential_host_not_allowed)
      #   The request includes a host that no credential may reach.
      #
      #   @param error_code [Symbol, :credential_host_not_allowed]
    end
  end
end
