# frozen_string_literal: true

module Anthropic
  module Helpers
    module Bedrock
      class Client
        # The first-party beta resources, with those of {Anthropic::Resources::Beta::Bedrock} in place of their namesakes.
        class Beta < Anthropic::Resources::Beta
          # @return [Anthropic::Resources::Beta::Bedrock::BedrockAgents]
          attr_reader :agents

          # @return [Anthropic::Resources::Beta::Bedrock::BedrockSessions]
          attr_reader :sessions

          # @return [Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores]
          attr_reader :memory_stores

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            super
            bedrock = Anthropic::Resources::Beta::Bedrock.new(client: client)
            @agents = bedrock.agents
            @sessions = bedrock.sessions
            @memory_stores = bedrock.memory_stores
          end
        end
        private_constant :Beta
      end
    end
  end
end
