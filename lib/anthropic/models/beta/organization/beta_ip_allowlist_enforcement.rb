# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaIPAllowlistEnforcement
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # The organization's allowlist is enforced.
          variant :enabled, -> { Anthropic::Beta::Organization::BetaIPAllowlistEnforcementEnabled }

          # The organization's allowlist is not enforced.
          variant :disabled, -> { Anthropic::Beta::Organization::BetaIPAllowlistEnforcementDisabled }

          module Type
            extend Anthropic::Internal::Type::Enum

            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementEnabled, Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementDisabled)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcement} for more
          # details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcement::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress, Anthropic::Models::Beta::Organization::BetaIPAllowlistAdminAccessListedAddressesOnly] :admin_access Whether people who manage the list may open its settings page from an address ou
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementEnabled, Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementDisabled]
          def self.new(type:, **args)
            case type.to_sym
            when :enabled
              Anthropic::Beta::Organization::BetaIPAllowlistEnforcementEnabled.new(**args)
            when :disabled
              Anthropic::Beta::Organization::BetaIPAllowlistEnforcementDisabled.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
