# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistEnforcementEnabled < Anthropic::Internal::Type::BaseModel
          # @!attribute admin_access
          #   Whether people who manage the list may open its settings page from an address
          #   outside it, where that page is available. This does not exempt API keys.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly]
          required :admin_access, union: -> { Anthropic::Beta::Organization::BetaIPAllowlistAdminAccess }

          # @!attribute type
          #
          #   @return [Symbol, :enabled]
          required :type, const: :enabled

          # @!method initialize(admin_access:, type: :enabled)
          #   The organization's allowlist is enforced.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementEnabled} for
          #   more details.
          #
          #   @param admin_access [Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly] Whether people who manage the list may open its settings page from an address ou
          #
          #   @param type [Symbol, :enabled]
        end
      end
    end
  end
end
