# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryNotAvailableErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :repository_not_available]
          required :error_code, const: :repository_not_available

          # @!attribute repositories
          #   Each such entry as sent, in the order sent.
          #
          #   @return [Array<String>]
          required :repositories, Anthropic::Internal::Type::ArrayOf[String]

          # @!method initialize(repositories:, error_code: :repository_not_available)
          #   An added entry names nothing available to the organization.
          #
          #   @param repositories [Array<String>] Each such entry as sent, in the order sent.
          #
          #   @param error_code [Symbol, :repository_not_available]
        end
      end
    end
  end
end
