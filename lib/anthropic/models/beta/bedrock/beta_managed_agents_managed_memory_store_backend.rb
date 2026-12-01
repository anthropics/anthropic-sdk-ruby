# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsManagedMemoryStoreBackend < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :managed]
          required :type, const: :managed

          # @!method initialize(type: :managed)
          #   The service manages the memories. You supply no S3 bucket, and nothing is
          #   mounted in the sandbox.
          #
          #   @param type [Symbol, :managed]
        end
      end
    end
  end
end
