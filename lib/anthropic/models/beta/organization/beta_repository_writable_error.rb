# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry of `read_only_repositories` names a repository that the Bundle
        # grants write access to, and the request leaves `repositories` out.
        class BetaRepositoryWritableError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :repository_writable]

          # @return [Anthropic::Models::Beta::Organization::BetaRepositoryWritableErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
