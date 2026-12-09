# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::IPAllowlist#retrieve
        class BetaIPAllowlist < Anthropic::Internal::Type::BaseModel
          # @!attribute enforcement
          #   Whether the list is enforced. Read-only: turn enforcement on or off in the
          #   organization's settings.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementEnabled, Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementDisabled]
          required :enforcement, union: -> { Anthropic::Beta::Organization::BetaIPAllowlistEnforcement }

          # @!attribute ip_ranges
          #   The allowed ranges in CIDR notation, sorted by their text.
          #
          #   @return [Array<String>]
          required :ip_ranges, Anthropic::Internal::Type::ArrayOf[String]

          # @!attribute ip_ranges_version
          #   An opaque version of `ip_ranges`. Send it with a replace, so that the replace
          #   cannot overwrite a change made since this read.
          #
          #   @return [String]
          required :ip_ranges_version, String

          # @!attribute type
          #
          #   @return [Symbol, :ip_allowlist]
          required :type, const: :ip_allowlist

          # @!method initialize(enforcement:, ip_ranges:, ip_ranges_version:, type: :ip_allowlist)
          #   The organization's IP allowlist.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaIPAllowlist} for more details.
          #
          #   @param enforcement [Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementEnabled, Anthropic::Models::Beta::Organization::BetaIPAllowlistEnforcementDisabled] Whether the list is enforced. Read-only: turn enforcement on or off in the organ
          #
          #   @param ip_ranges [Array<String>] The allowed ranges in CIDR notation, sorted by their text.
          #
          #   @param ip_ranges_version [String] An opaque version of `ip_ranges`. Send it with a replace, so that the replace ca
          #
          #   @param type [Symbol, :ip_allowlist]
        end
      end
    end
  end
end
