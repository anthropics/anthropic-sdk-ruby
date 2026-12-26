# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginMarketplaceValidationPluginWarning < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #   A stable identifier for the kind of warning. `message` says what to do, if
          #   anything. More codes may be added.
          #
          #   @return [String]
          required :error_code, String

          # @!attribute message
          #   What the warning is about, such as what would be left out and why.
          #
          #   @return [String]
          required :message, String

          # @!method initialize(error_code:, message:)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaPluginMarketplaceValidationPluginWarning}
          #   for more details.
          #
          #   @param error_code [String] A stable identifier for the kind of warning.
          #
          #   @param message [String] What the warning is about, such as what would be left out and why.
        end
      end
    end
  end
end
