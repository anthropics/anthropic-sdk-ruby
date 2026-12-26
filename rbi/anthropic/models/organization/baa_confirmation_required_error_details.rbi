# typed: strong

module Anthropic
  module Models
    module Organization
      class BAAConfirmationRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::BAAConfirmationRequiredErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The organization has a Business Associate Agreement (BAA), which does not cover
        # Enterprise Frontier Safeguards, so the request changed nothing. Make the change
        # in the Claude Console and confirm that no protected health information (PHI)
        # will be sent to the Workspace.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :baa_confirmation_required)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
