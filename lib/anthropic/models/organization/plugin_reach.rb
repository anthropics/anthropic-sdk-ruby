# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module PluginReach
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
