# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistTooManyRangesErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The most ranges the list can hold.
          sig { returns(Integer) }
          attr_accessor :max_ranges

          # The list would grow past the most ranges it can hold.
          sig do
            params(max_ranges: Integer, error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The most ranges the list can hold.
            max_ranges:,
            error_code: :ip_allowlist_too_many_ranges
          )
          end

          sig { override.returns({ error_code: Symbol, max_ranges: Integer }) }
          def to_hash
          end
        end
      end
    end
  end
end
