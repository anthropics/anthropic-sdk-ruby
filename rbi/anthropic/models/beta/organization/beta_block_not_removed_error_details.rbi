# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBlockNotRemovedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The connector was enabled and the Connector Request approved, but its Connector
          # Request Block could not be removed. Repeat the request, or delete the block, to
          # finish.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :block_not_removed)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
