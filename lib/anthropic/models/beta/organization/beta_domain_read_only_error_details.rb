# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainReadOnlyErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :domain_read_only]
          required :error_code, const: :domain_read_only

          # @!method initialize(error_code: :domain_read_only)
          #   The Bundle Domain is read-only.
          #
          #   @param error_code [Symbol, :domain_read_only]
        end
      end
    end
  end
end
