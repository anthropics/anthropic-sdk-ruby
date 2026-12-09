# typed: strong

module Anthropic
  module Models
    module Organization
      class ComplianceAPIInUseErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::ComplianceAPIInUseErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The Compliance API can't be disabled because the organization has a feature that
        # requires it. The error message says which feature. For help, contact Anthropic
        # support.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :compliance_api_in_use)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
