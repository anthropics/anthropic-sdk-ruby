# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # A key in `tags` does not exactly match the name of one of the organization's tag
          # keys (case-sensitive).
          class BetaUnknownTagKeyError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails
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
