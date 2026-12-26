# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds a Plugin that is not available to the organization.
        class BetaPluginNotAvailableError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
