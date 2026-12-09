# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry would raise read-only access that the Bundle grants. Read-only
        # access is changed in claude.ai.
        class BetaRepositoryReadOnlyError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :repository_read_only]

          # @return [Anthropic::Models::Beta::Organization::BetaRepositoryReadOnlyErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaRepositoryReadOnlyErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
