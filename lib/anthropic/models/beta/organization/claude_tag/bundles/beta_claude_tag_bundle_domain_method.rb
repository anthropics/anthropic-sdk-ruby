# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # An HTTP method.
            module BetaClaudeTagBundleDomainMethod
              extend Anthropic::Internal::Type::Enum

              GET = :GET
              HEAD = :HEAD
              POST = :POST
              PUT = :PUT
              PATCH = :PATCH
              DELETE = :DELETE
              OPTIONS = :OPTIONS

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
