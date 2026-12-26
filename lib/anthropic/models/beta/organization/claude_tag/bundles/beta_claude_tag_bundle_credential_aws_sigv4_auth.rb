# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialAWSSigV4Auth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :aws_sigv4]
              required :type, const: :aws_sigv4

              # @!method initialize(type: :aws_sigv4)
              #   A credential of the type `aws_sigv4`, which is managed in claude.ai.
              #
              #   @param type [Symbol, :aws_sigv4]
            end
          end
        end
      end
    end
  end
end
