# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainAllow < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :allow]
              required :type, const: :allow

              # @!method initialize(type: :allow)
              #   Let the requests through.
              #
              #   @param type [Symbol, :allow]
            end
          end
        end
      end
    end
  end
end
