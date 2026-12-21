# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :domain_limit_exceeded]
          required :error_code, const: :domain_limit_exceeded

          # @!method initialize(error_code: :domain_limit_exceeded)
          #   The Bundle holds as many Bundle Domains as it can. Only a create returns this.
          #
          #   @param error_code [Symbol, :domain_limit_exceeded]
        end
      end
    end
  end
end
