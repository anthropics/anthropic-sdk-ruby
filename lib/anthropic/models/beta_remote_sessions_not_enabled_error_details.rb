# frozen_string_literal: true

module Anthropic
  module Models
    class BetaRemoteSessionsNotEnabledErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :remote_sessions_not_enabled]
      required :error_code, const: :remote_sessions_not_enabled

      # @!method initialize(error_code: :remote_sessions_not_enabled)
      #   Remote sessions are not enabled for the organization.
      #
      #   @param error_code [Symbol, :remote_sessions_not_enabled]
    end
  end
end
