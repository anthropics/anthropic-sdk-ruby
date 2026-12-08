# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :plugin_limit_exceeded]
          required :error_code, const: :plugin_limit_exceeded

          # @!method initialize(error_code: :plugin_limit_exceeded)
          #   The update adds an entry, and the list would hold more distinct entries than the
          #   limit.
          #
          #   @param error_code [Symbol, :plugin_limit_exceeded]
        end
      end
    end
  end
end
