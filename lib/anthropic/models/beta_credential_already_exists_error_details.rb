# frozen_string_literal: true

module Anthropic
  module Models
    class BetaCredentialAlreadyExistsErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute credential_id
      #   That credential's identifier, starting with `apc_`.
      #
      #   @return [String]
      required :credential_id, String

      # @!attribute error_code
      #
      #   @return [Symbol, :credential_already_exists]
      required :error_code, const: :credential_already_exists

      # @!method initialize(credential_id:, error_code: :credential_already_exists)
      #   Another credential of the Bundle has the same `allowed_hosts` and
      #   `path_prefixes`.
      #
      #   @param credential_id [String] That credential's identifier, starting with `apc_`.
      #
      #   @param error_code [Symbol, :credential_already_exists]
    end
  end
end
