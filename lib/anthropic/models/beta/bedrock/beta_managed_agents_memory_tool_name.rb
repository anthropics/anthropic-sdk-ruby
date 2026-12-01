# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
        # `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.
        module BetaManagedAgentsMemoryToolName
          extend Anthropic::Internal::Type::Enum

          MEMORY_LIST = :memory_list
          MEMORY_READ = :memory_read
          MEMORY_SEARCH = :memory_search
          MEMORY_WRITE = :memory_write
          MEMORY_STR_REPLACE = :memory_str_replace
          MEMORY_APPEND = :memory_append
          MEMORY_DELETE = :memory_delete

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
