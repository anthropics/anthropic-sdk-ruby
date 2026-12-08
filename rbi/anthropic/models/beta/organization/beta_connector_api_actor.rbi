# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorAPIActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorAPIActor,
                Anthropic::Internal::AnyHash
              )
            end

          # Tagged ID of the API key (`apikey_` prefix).
          sig { returns(String) }
          attr_accessor :api_key_id

          # Actor type. Always `api_actor`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The Admin API key that acted, identified by its ID.
          sig do
            params(api_key_id: String, type: Symbol).returns(T.attached_class)
          end
          def self.new(
            # Tagged ID of the API key (`apikey_` prefix).
            api_key_id:,
            # Actor type. Always `api_actor`.
            type: :api_actor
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
