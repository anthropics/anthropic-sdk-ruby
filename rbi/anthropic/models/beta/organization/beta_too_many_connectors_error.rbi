# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization has more connectors than this endpoint can list or, with the
        # `enabled` filter, more connector tool restrictions than it can filter by, and
        # retrying will not help. The message says whether listing without `enabled` will.
        class BetaTooManyConnectorsError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
