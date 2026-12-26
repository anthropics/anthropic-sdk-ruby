# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # There are more connector requests than this endpoint can read in one call, and
        # retrying will not help. The message says which filter, if any, narrows the call.
        class BetaTooManyConnectorRequestsError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
