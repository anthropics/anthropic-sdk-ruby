# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaIPAllowlistAdminAccess
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress,
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ANY_ADDRESS =
              T.let(
                :any_address,
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Type::TaggedSymbol
              )
            LISTED_ADDRESSES_ONLY =
              T.let(
                :listed_addresses_only,
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Variants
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
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Type::OrSymbol
            ).returns(
              Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess::Variants
            )
          end
          def self.new(type:)
          end
        end
      end
    end
  end
end
