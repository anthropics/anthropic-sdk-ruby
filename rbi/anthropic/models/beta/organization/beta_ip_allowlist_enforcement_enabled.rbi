# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistEnforcementEnabled < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcementEnabled,
                Anthropic::Internal::AnyHash
              )
            end

          # Whether people who manage the list may open its settings page from an address
          # outside it, where that page is available. This does not exempt API keys.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Variants
            )
          end
          attr_accessor :admin_access

          sig { returns(Symbol) }
          attr_accessor :type

          # The organization's allowlist is enforced.
          sig do
            params(
              admin_access:
                T.any(
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress::OrHash,
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether people who manage the list may open its settings page from an address
            # outside it, where that page is available. This does not exempt API keys.
            admin_access:,
            type: :enabled
          )
          end

          sig do
            override.returns(
              {
                admin_access:
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Variants,
                type: Symbol
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
