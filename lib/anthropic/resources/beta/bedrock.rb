# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        # @return [Anthropic::Resources::Beta::Bedrock::BedrockAgents]
        attr_reader :agents

        # @return [Anthropic::Resources::Beta::Bedrock::BedrockSessions]
        attr_reader :sessions

        # @return [Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores]
        attr_reader :memory_stores

        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @agents = Anthropic::Resources::Beta::Bedrock::BedrockAgents.new(client: client)
          @sessions = Anthropic::Resources::Beta::Bedrock::BedrockSessions.new(client: client)
          @memory_stores = Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores.new(client: client)
        end
      end
    end
  end
end
