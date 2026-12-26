# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # A range the request adds is broader than the API accepts.
        class BetaIPAllowlistRangeTooBroadError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
