# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key accepts any value except the archived values on its list, and this
          # is one of them, so only a project that already has it can keep it. Use another
          # value.
          class BetaTagValueArchivedError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails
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
