# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolset20261030Params < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :memory_toolset_20261030]
          required :type, const: :memory_toolset_20261030

          # @!attribute configs
          #   Per-tool configuration overrides. Null is treated as an empty array.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams>, nil]
          optional :configs,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams
                     ]
                   },
                   nil?: true

          # @!attribute default_config
          #   Default configuration applied to all tools in this set. Defaults: `enabled`
          #   true, `permission_policy` `always_allow`.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams, nil]
          optional :default_config,
                   -> { Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams },
                   nil?: true

          # @!method initialize(configs: nil, default_config: nil, type: :memory_toolset_20261030)
          #   Gives an agent the memory tools, through which it reads and writes the memory
          #   stores attached to its session. An entry with `type` alone enables every memory
          #   tool with `always_allow`.
          #
          #   A thread is offered a memory tool only if its own agent's entry enables it and
          #   the session has a `memory_store` resource. A writing tool also needs a store
          #   attached `read_write`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params}
          #   for more details.
          #
          #   @param configs [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams>, nil] Per-tool configuration overrides. Null is treated as an empty array.
          #
          #   @param default_config [Anthropic::Models::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams, nil] Default configuration applied to all tools in this set. Defaults: `enabled` true
          #
          #   @param type [Symbol, :memory_toolset_20261030]
        end
      end
    end
  end
end
