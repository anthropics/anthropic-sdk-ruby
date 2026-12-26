# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistChangesDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_changes_disabled]
          required :error_code, const: :ip_allowlist_changes_disabled

          # @!method initialize(error_code: :ip_allowlist_changes_disabled)
          #   Anthropic sets this organization's IP allowlist, so only Anthropic support can
          #   change it.
          #
          #   @param error_code [Symbol, :ip_allowlist_changes_disabled]
        end
      end
    end
  end
end
