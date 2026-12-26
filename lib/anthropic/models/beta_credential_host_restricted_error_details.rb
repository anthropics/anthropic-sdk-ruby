# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialHostRestrictedErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :credential_host_restricted]
      required :error_code, const: :credential_host_restricted

      # @!method initialize(error_code: :credential_host_restricted)
      #   The organization has a network rule that blocks requests to a host in the
      #   request or requires approval for them.
      #
      #   @param error_code [Symbol, :credential_host_restricted]
    end
  end
end
