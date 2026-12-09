# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts only its active listed values, or the value the project
          # already has. Add the value to the list first; an archived value must be made
          # active again in claude.ai's settings.
          class BetaTagValueNotOnListError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails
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
