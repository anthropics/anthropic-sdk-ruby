# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResource,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the resource.
          sig { returns(String) }
          attr_accessor :id

          # When the resource was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # What the path holds. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # How the agent should use the path. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Whether the agent writes finished work here.
          sig { returns(T::Boolean) }
          attr_accessor :is_output

          # Absolute path of the folder or file.
          sig { returns(String) }
          attr_accessor :path

          sig { returns(Symbol) }
          attr_accessor :type

          # When the resource was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # A folder or file that the session's sandbox already holds.
          sig do
            params(
              id: String,
              created_at: Time,
              description: T.nilable(String),
              instructions: T.nilable(String),
              is_output: T::Boolean,
              path: String,
              updated_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the resource.
            id:,
            # When the resource was created.
            created_at:,
            # What the path holds. Null if unset.
            description:,
            # How the agent should use the path. Null if unset.
            instructions:,
            # Whether the agent writes finished work here.
            is_output:,
            # Absolute path of the folder or file.
            path:,
            # When the resource was last updated.
            updated_at:,
            type: :sandbox_path
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                description: T.nilable(String),
                instructions: T.nilable(String),
                is_output: T::Boolean,
                path: String,
                type: Symbol,
                updated_at: Time
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
