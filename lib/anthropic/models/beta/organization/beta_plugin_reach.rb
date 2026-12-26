# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginReach
          extend Anthropic::Internal::Type::Enum

          CONTAINED = :contained
          PRIVILEGED = :privileged
          REMOTE = :remote

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
