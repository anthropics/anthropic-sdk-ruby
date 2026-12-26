# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainBlock < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :block]
              required :type, const: :block

              # @!method initialize(type: :block)
              #   Refuse the requests.
              #
              #   @param type [Symbol, :block]
            end
          end
        end
      end
    end
  end
end
