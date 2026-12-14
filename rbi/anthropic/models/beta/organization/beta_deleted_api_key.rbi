# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDeletedAPIKey < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDeletedAPIKey,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the deleted API key.
          sig { returns(String) }
          attr_accessor :api_key_id

          # Deleted object type. Always `"api_key_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          # A deleted Admin API key.
          sig do
            params(api_key_id: String, type: Symbol).returns(T.attached_class)
          end
          def self.new(
            # ID of the deleted API key.
            api_key_id:,
            # Deleted object type. Always `"api_key_deleted"`.
            type: :api_key_deleted
          )
          end

          sig { override.returns({ api_key_id: String, type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
