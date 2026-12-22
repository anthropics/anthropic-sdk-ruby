# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainReadOnlyErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The Bundle Domain is read-only.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :domain_read_only)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
