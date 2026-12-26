# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistAdminAccessListedAddressesOnly < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :listed_addresses_only]
          required :type, const: :listed_addresses_only

          # @!method initialize(type: :listed_addresses_only)
          #   People who manage the list must open its settings page from a listed address.
          #
          #   @param type [Symbol, :listed_addresses_only]
        end
      end
    end
  end
end
