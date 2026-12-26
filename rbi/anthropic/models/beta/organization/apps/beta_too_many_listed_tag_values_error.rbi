# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key already has the maximum number of active values on its list. Archive
          # values in claude.ai's settings first.
          class BetaTooManyListedTagValuesError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails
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
