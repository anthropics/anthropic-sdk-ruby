# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        # @see Anthropic::Resources::Beta::Sessions::Resources#delete
        class BetaManagedAgentsDeleteSessionResource < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `session_resource_id` instead; `id` always has the same value.
          #
          #   @return [String]
          required :id, String

          # @!attribute session_resource_id
          #   ID of the deleted session resource.
          #
          #   @return [String]
          required :session_resource_id, String

          # @!attribute type
          #
          #   @return [Symbol, :session_resource_deleted]
          required :type, const: :session_resource_deleted

          # @!method initialize(id:, session_resource_id:, type: :session_resource_deleted)
          #   Confirmation of resource deletion.
          #
          #   @param id [String]
          #
          #   @param session_resource_id [String] ID of the deleted session resource.
          #
          #   @param type [Symbol, :session_resource_deleted]
        end
      end
    end
  end
end
