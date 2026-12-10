# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value and has reached its limit of different values that
          # are not on its list. Use a value it has had before, use another tag key, or have
          # an owner switch it to a list in claude.ai's settings and add the value to the
          # list.
          class BetaTooManyUnlistedTagValuesError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails
              )
            end
            def details
            end
          end
        end
      end
    end
  end
end
