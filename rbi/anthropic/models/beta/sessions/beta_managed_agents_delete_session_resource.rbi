# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsDeleteSessionResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsDeleteSessionResource,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `session_resource_id` instead; `id` always has the same value.
          sig { returns(String) }
          attr_accessor :id

          # ID of the deleted session resource.
          sig { returns(String) }
          attr_accessor :session_resource_id

          sig { returns(Symbol) }
          attr_accessor :type

          # Confirmation of resource deletion.
          sig do
            params(
              id: String,
              session_resource_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # ID of the deleted session resource.
            session_resource_id:,
            type: :session_resource_deleted
          )
          end

          sig do
            override.returns(
              { id: String, session_resource_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
