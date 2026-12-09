# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorSystemActor < Anthropic::Internal::Type::BaseModel
          # @!attribute service
          #   Which Anthropic process acted: `default-connectors`, which adds an
          #   organization's default connectors, or `connector-migration`, which turned the
          #   organization's earlier Google integrations (Gmail, Google Calendar, Google
          #   Drive) into connectors. Always set on a Connector.
          #
          #   @return [String, nil]
          required :service, String, nil?: true

          # @!attribute type
          #   Actor type. Always `system_actor`.
          #
          #   @return [Symbol, :system_actor]
          required :type, const: :system_actor

          # @!method initialize(service:, type: :system_actor)
          #   An automated Anthropic process, acting without a member or an API key.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnectorSystemActor} for more
          #   details.
          #
          #   @param service [String, nil] Which Anthropic process acted: `default-connectors`, which adds an organization'
          #
          #   @param type [Symbol, :system_actor] Actor type. Always `system_actor`.
        end
      end
    end
  end
end
