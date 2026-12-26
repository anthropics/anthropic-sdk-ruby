# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class SpendLimitDeleteResponse < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Models::Beta::Organization::SpendLimitDeleteResponse,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `spend_limit_id` instead; `id` always has the same value.
          sig { returns(String) }
          attr_accessor :id

          # ID of the deleted spend limit.
          sig { returns(String) }
          attr_accessor :spend_limit_id

          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, spend_limit_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            id:,
            # ID of the deleted spend limit.
            spend_limit_id:,
            type: :spend_limit_deleted
          )
          end

          sig do
            override.returns(
              { id: String, spend_limit_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
