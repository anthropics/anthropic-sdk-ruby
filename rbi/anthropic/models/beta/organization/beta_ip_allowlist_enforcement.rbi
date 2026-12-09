# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaIPAllowlistEnforcement
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcementEnabled,
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcementDisabled
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Type::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Type::OrSymbol,
              admin_access:
                T.any(
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress::OrHash,
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly::OrHash
                )
            ).returns(
              Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Variants
            )
          end
          def self.new(
            type:,
            # Whether people who manage the list may open its settings page from an address
            # outside it, where that page is available. This does not exempt API keys.
            admin_access: nil
          )
          end
        end
      end
    end
  end
end
