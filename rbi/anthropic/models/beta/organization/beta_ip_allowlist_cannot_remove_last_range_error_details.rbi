# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistCannotRemoveLastRangeErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The list cannot be empty while it is enforced. Add a range, or turn enforcement
          # off first.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :ip_allowlist_cannot_remove_last_range)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
