# typed: strong

module Anthropic
  module Models
    BetaReportPageTooLargeErrorDetails =
      Beta::BetaReportPageTooLargeErrorDetails

    module Beta
      class BetaReportPageTooLargeErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaReportPageTooLargeErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The requested page of the report has more usage than one page can hold. Send a
        # lower `limit` and page through the rest.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :report_page_too_large)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
