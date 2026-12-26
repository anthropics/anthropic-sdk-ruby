# typed: strong

module Anthropic
  module Models
    BetaSchemaEnforcementFailedStopDetails =
      Beta::BetaSchemaEnforcementFailedStopDetails

    module Beta
      class BetaSchemaEnforcementFailedStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaSchemaEnforcementFailedStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The model's output didn't match your schema.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :schema_enforcement_failed)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
