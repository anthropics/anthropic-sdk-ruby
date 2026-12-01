# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
        # `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.
        module BetaManagedAgentsMemoryToolName
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MEMORY_LIST =
            T.let(
              :memory_list,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_READ =
            T.let(
              :memory_read,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_SEARCH =
            T.let(
              :memory_search,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_WRITE =
            T.let(
              :memory_write,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_STR_REPLACE =
            T.let(
              :memory_str_replace,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_APPEND =
            T.let(
              :memory_append,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          MEMORY_DELETE =
            T.let(
              :memory_delete,
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
