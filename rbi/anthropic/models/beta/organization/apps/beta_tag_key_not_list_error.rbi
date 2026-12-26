# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value, so this API does not list its values or add
          # values to it. An owner can switch it to a list in claude.ai's settings.
          class BetaTagKeyNotListError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails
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
