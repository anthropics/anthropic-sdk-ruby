# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaIPAllowlistAdminAccess
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # People who manage the list may open its settings page from any address.
          variant :any_address, -> { Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress }

          # People who manage the list must open its settings page from a listed address.
          variant :listed_addresses_only,
                  -> { Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly }

          module Type
            extend Anthropic::Internal::Type::Enum

            ANY_ADDRESS = :any_address
            LISTED_ADDRESSES_ONLY = :listed_addresses_only

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccess::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly]
          def self.new(type:, **args)
            case type.to_sym
            when :any_address
              Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress.new(**args)
            when :listed_addresses_only
              Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
