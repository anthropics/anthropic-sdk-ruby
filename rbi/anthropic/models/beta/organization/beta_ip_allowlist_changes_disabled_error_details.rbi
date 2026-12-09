# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistChangesDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Anthropic sets this organization's IP allowlist, so only Anthropic support can
          # change it.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :ip_allowlist_changes_disabled)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
