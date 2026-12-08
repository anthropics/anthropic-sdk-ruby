# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTooManyConnectorsErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The organization has more connectors than this endpoint can list or, with the
          # `enabled` filter, more connector tool restrictions than it can filter by, and
          # retrying will not help. The message says whether listing without `enabled` will.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :too_many_connectors)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
