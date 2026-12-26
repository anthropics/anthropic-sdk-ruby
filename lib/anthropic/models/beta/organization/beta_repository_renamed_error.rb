# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry is a former name of a repository that is available to the
        # organization.
        class BetaRepositoryRenamedError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :repository_renamed]

          # @return [Anthropic::Models::Beta::Organization::BetaRepositoryRenamedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
