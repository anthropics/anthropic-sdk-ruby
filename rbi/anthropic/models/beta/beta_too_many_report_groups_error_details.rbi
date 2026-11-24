# typed: strong

module Anthropic
  module Models
    BetaTooManyReportGroupsErrorDetails =
      Beta::BetaTooManyReportGroupsErrorDetails

    module Beta
      class BetaTooManyReportGroupsErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaTooManyReportGroupsErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # A day in the report has usage in more groups than the report can return. The
        # error message names the endpoint to use instead.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :too_many_report_groups)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
