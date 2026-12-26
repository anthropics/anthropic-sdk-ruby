# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlist < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlist,
                Anthropic::Internal::AnyHash
              )
            end

          # Whether the list is enforced. Read-only: turn enforcement on or off in the
          # organization's settings.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Variants
            )
          end
          attr_accessor :enforcement

          # The allowed ranges in CIDR notation, sorted by their text.
          sig { returns(T::Array[String]) }
          attr_accessor :ip_ranges

          # An opaque version of `ip_ranges`. Send it with a replace, so that the replace
          # cannot overwrite a change made since this read.
          sig { returns(String) }
          attr_accessor :ip_ranges_version

          sig { returns(Symbol) }
          attr_accessor :type

          # The organization's IP allowlist.
          sig do
            params(
              enforcement:
                T.any(
                  Anthropic::Beta::Organization::BetaIPAllowlistEnforcementEnabled::OrHash,
                  Anthropic::Beta::Organization::BetaIPAllowlistEnforcementDisabled::OrHash
                ),
              ip_ranges: T::Array[String],
              ip_ranges_version: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether the list is enforced. Read-only: turn enforcement on or off in the
            # organization's settings.
            enforcement:,
            # The allowed ranges in CIDR notation, sorted by their text.
            ip_ranges:,
            # An opaque version of `ip_ranges`. Send it with a replace, so that the replace
            # cannot overwrite a change made since this read.
            ip_ranges_version:,
            type: :ip_allowlist
          )
          end

          sig do
            override.returns(
              {
                enforcement:
                  Anthropic::Beta::Organization::BetaIPAllowlistEnforcement::Variants,
                ip_ranges: T::Array[String],
                ip_ranges_version: String,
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
