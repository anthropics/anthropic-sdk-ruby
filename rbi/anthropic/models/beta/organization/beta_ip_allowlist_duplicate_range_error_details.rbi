# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistDuplicateRangeErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The network, normalized.
          sig { returns(String) }
          attr_accessor :ip_range

          # Two elements of `ip_ranges` are the same network.
          sig do
            params(ip_range: String, error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The network, normalized.
            ip_range:,
            error_code: :ip_allowlist_duplicate_range
          )
          end

          sig { override.returns({ error_code: Symbol, ip_range: String }) }
          def to_hash
          end
        end
      end
    end
  end
end
