# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathSkillParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
          # segment and no template variable. Not `/mnt/memory` or anything under it,
          # because sessions write there.
          sig { returns(String) }
          attr_accessor :path

          sig { returns(Symbol) }
          attr_accessor :type

          # A folder in the session's sandbox that contains skills. The session's agent must
          # have the `read` tool enabled.
          sig { params(path: String, type: Symbol).returns(T.attached_class) }
          def self.new(
            # Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
            # segment and no template variable. Not `/mnt/memory` or anything under it,
            # because sessions write there.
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
