# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginMarketplaceSource
          extend Anthropic::Internal::Type::Enum

          DIRECTORY = :directory
          GITHUB = :github
          GITLAB = :gitlab
          MANUAL = :manual
          PUBLIC_GIT = :public_git

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
