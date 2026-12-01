# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemMemoryStoreResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the resource.
          sig { returns(String) }
          attr_accessor :id

          # ID of the attached memory store (`memstore_...`).
          sig { returns(String) }
          attr_accessor :memory_store_id

          sig { returns(Symbol) }
          attr_accessor :type

          # A memory store attached to a `session`, as the list of sessions on Amazon
          # Bedrock returns it: the type tag and the two IDs only. Retrieve the session to
          # read the resource's other fields.
          sig do
            params(id: String, memory_store_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Unique identifier of the resource.
            id:,
            # ID of the attached memory store (`memstore_...`).
            memory_store_id:,
            type: :memory_store
          )
          end

          sig do
            override.returns(
              { id: String, memory_store_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
