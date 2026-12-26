# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Two elements of `ip_ranges` are the same network.
        class BetaIPAllowlistDuplicateRangeError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
