# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The members waiting on the connector were denied, but the Connector Request
        # Block could not be recorded. Repeat the request to finish.
        class BetaBlockNotRecordedError < Anthropic::Errors::ServiceUnavailableError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
