# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryWritableErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :repository_writable]
          required :error_code, const: :repository_writable

          # @!attribute repositories
          #   Each such entry as sent, in the order sent.
          #
          #   @return [Array<String>]
          required :repositories, Anthropic::Internal::Type::ArrayOf[String]

          # @!method initialize(repositories:, error_code: :repository_writable)
          #   An added entry of `read_only_repositories` names a repository that the Bundle
          #   grants write access to, and the request leaves `repositories` out.
          #
          #   @param repositories [Array<String>] Each such entry as sent, in the order sent.
          #
          #   @param error_code [Symbol, :repository_writable]
        end
      end
    end
  end
end
