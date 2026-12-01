# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathResourceParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
          # no ".." segment and no template variable.
          sig { returns(String) }
          attr_accessor :path

          sig { returns(Symbol) }
          attr_accessor :type

          # What the path holds. Given to the model as context. Up to 1024 characters.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # How the agent should use the path. Given to the model as context. Up to 4096
          # characters.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Whether the agent writes finished work here. If true, the model is told to put
          # finished work there. Defaults to false, which null also selects.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :is_output

          # A folder or file that the session's sandbox already holds. Nothing is mounted,
          # and the path is not checked to exist. The session's agent must have the `read`
          # tool enabled.
          sig do
            params(
              path: String,
              description: T.nilable(String),
              instructions: T.nilable(String),
              is_output: T.nilable(T::Boolean),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
            # no ".." segment and no template variable.
            path:,
            # What the path holds. Given to the model as context. Up to 1024 characters.
            description: nil,
            # How the agent should use the path. Given to the model as context. Up to 4096
            # characters.
            instructions: nil,
            # Whether the agent writes finished work here. If true, the model is told to put
            # finished work there. Defaults to false, which null also selects.
            is_output: nil,
            type: :sandbox_path
          )
          end

          sig do
            override.returns(
              {
                path: String,
                type: Symbol,
                description: T.nilable(String),
                instructions: T.nilable(String),
                is_output: T.nilable(T::Boolean)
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
