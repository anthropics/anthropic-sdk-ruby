# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginInstallationPreference
          extend Anthropic::Internal::Type::Enum

          AUTO_INSTALL = :auto_install
          AVAILABLE = :available
          NOT_AVAILABLE = :not_available
          REQUIRED = :required

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
