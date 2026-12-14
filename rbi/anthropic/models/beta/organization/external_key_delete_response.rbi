# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class ExternalKeyDeleteResponse < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Models::Beta::Organization::ExternalKeyDeleteResponse,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `external_key_id` instead; `id` always has the same value.
          #
          # ID of the deleted External Key.
          sig { returns(String) }
          attr_accessor :id

          # ID of the deleted External Key.
          sig { returns(String) }
          attr_accessor :external_key_id

          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, external_key_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the deleted External Key.
            id:,
            # ID of the deleted External Key.
            external_key_id:,
            type: :external_key_deleted
          )
          end

          sig do
            override.returns(
              { id: String, external_key_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
