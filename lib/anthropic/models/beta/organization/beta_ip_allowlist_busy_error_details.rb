# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistBusyErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_busy]
          required :error_code, const: :ip_allowlist_busy

          # @!method initialize(error_code: :ip_allowlist_busy)
          #   Other changes to the organization were in progress, so nothing was saved. Repeat
          #   the request.
          #
          #   @param error_code [Symbol, :ip_allowlist_busy]
        end
      end
    end
  end
end
