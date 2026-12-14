# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module PluginOwnerType
        extend Anthropic::Internal::Type::Enum

        ORGANIZATION = :organization
        USER = :user

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
