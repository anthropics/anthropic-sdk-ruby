# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolset20261030 < Anthropic::Internal::Type::BaseModel
          # @!attribute configs
          #   The entries the request sent, in its order. Empty if it sent none.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig>]
          required :configs,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig
                     ]
                   }

          # @!attribute default_config
          #   Resolved default configuration for agent tools.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAgentToolsetDefaultConfig]
          required :default_config, -> { Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig }

          # @!attribute type
          #
          #   @return [Symbol, :memory_toolset_20261030]
          required :type, const: :memory_toolset_20261030

          # @!method initialize(configs:, default_config:, type: :memory_toolset_20261030)
          #   The memory toolset of an agent, with every default filled in.
          #
          #   @param configs [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig>] The entries the request sent, in its order. Empty if it sent none.
          #
          #   @param default_config [Anthropic::Models::Beta::BetaManagedAgentsAgentToolsetDefaultConfig] Resolved default configuration for agent tools.
          #
          #   @param type [Symbol, :memory_toolset_20261030]
        end
      end
    end
  end
end
