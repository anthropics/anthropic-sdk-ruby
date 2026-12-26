# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Other changes to the organization were in progress, so nothing was saved. Repeat
        # the request.
        class BetaIPAllowlistBusyError < Anthropic::Errors::ConflictError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
