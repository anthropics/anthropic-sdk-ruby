# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathSkill < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill,
                Anthropic::Internal::AnyHash
              )
            end

          # Absolute path of the folder.
          sig { returns(String) }
          attr_accessor :path

          sig { returns(Symbol) }
          attr_accessor :type

          # A folder in the session's sandbox that contains skills, as returned in API
          # responses.
          sig { params(path: String, type: Symbol).returns(T.attached_class) }
          def self.new(
            # Absolute path of the folder.
            path:,
            type: :sandbox_path
          )
          end

          sig { override.returns({ path: String, type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
