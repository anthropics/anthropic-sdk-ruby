# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsManagedMemoryStoreBackend < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # The service manages the memories. You supply no S3 bucket, and nothing is
          # mounted in the sandbox.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :managed)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
