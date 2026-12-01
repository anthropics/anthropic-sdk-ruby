# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        sig { returns(Anthropic::Resources::Beta::Bedrock::BedrockAgents) }
        attr_reader :agents

        sig { returns(Anthropic::Resources::Beta::Bedrock::BedrockSessions) }
        attr_reader :sessions

        sig do
          returns(Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores)
        end
        attr_reader :memory_stores

        sig { params(client: Anthropic::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
