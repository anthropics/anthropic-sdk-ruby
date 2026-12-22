# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialHostInUseErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute credential_id
      #   That credential's identifier, starting with `apc_`.
      #
      #   @return [String]
      required :credential_id, String

      # @!attribute error_code
      #
      #   @return [Symbol, :credential_host_in_use]
      required :error_code, const: :credential_host_in_use

      # @!method initialize(credential_id:, error_code: :credential_host_in_use)
      #   `allowed_hosts` covers a host that a read-only credential of the Bundle also
      #   covers.
      #
      #   @param credential_id [String] That credential's identifier, starting with `apc_`.
      #
      #   @param error_code [Symbol, :credential_host_in_use]
    end
  end
end
