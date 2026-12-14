# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryReadOnlyErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :repository_read_only]
          required :error_code, const: :repository_read_only

          # @!attribute repositories
          #   Each such entry as sent, in the order sent.
          #
          #   @return [Array<String>]
          required :repositories, Anthropic::Internal::Type::ArrayOf[String]

          # @!method initialize(repositories:, error_code: :repository_read_only)
          #   An added entry of `repositories` would raise read-only access that the Bundle
          #   grants, and the request leaves `read_only_repositories` out.
          #
          #   @param repositories [Array<String>] Each such entry as sent, in the order sent.
          #
          #   @param error_code [Symbol, :repository_read_only]
        end
      end
    end
  end
end
