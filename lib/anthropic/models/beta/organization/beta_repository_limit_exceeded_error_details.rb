# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :repository_limit_exceeded]
          required :error_code, const: :repository_limit_exceeded

          # @!method initialize(error_code: :repository_limit_exceeded)
          #   The update adds an entry, and the request or the Bundle would hold more than the
          #   limit.
          #
          #   @param error_code [Symbol, :repository_limit_exceeded]
        end
      end
    end
  end
end
