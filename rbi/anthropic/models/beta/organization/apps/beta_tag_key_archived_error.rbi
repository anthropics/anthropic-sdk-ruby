# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # The tag key is archived. Values cannot be added to it, and a project's value for
          # it can only be removed or sent back unchanged.
          class BetaTagKeyArchivedError < Anthropic::Errors::BadRequestError
            sig { returns(Symbol) }
            def error_code
            end

            sig do
              returns(
                Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails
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
