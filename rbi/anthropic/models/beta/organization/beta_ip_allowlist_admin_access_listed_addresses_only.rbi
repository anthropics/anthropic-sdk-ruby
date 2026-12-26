# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistAdminAccessListedAddressesOnly < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # People who manage the list must open its settings page from a listed address.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :listed_addresses_only)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
