# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaStorageCapacityReachedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The request field at fault.
          sig { returns(String) }
          attr_accessor :field

          # Anthropic has no room for this External Storage at the moment. Contact your
          # Anthropic account team.
          sig do
            params(field: String, error_code: Symbol).returns(T.attached_class)
          end
          def self.new(
            # The request field at fault.
            field:,
            error_code: :storage_capacity_reached
          )
          end

          sig { override.returns({ error_code: Symbol, field: String }) }
          def to_hash
          end
        end
      end
    end
  end
end
