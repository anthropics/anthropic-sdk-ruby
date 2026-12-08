# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorToolPolicy < Anthropic::Internal::Type::BaseModel
          # @!attribute max_permission
          #   The most a member may choose for the tool: `allow` (Claude calls it without
          #   asking), `ask` (the member approves each call) or `blocked` (the tool cannot be
          #   used).
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy::MaxPermission]
          required :max_permission,
                   enum: -> { Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission }

          # @!attribute tool_name
          #   The tool's name, or `*` for the connector-wide default.
          #
          #   @return [String]
          required :tool_name, String

          # @!method initialize(max_permission:, tool_name:)
          #   The most that members may allow for one tool, set by an owner. The `*` entry
          #   applies to tools without their own entry.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy} for more
          #   details.
          #
          #   @param max_permission [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy::MaxPermission] The most a member may choose for the tool: `allow` (Claude calls it without aski
          #
          #   @param tool_name [String] The tool's name, or `*` for the connector-wide default.

          # The most a member may choose for the tool: `allow` (Claude calls it without
          # asking), `ask` (the member approves each call) or `blocked` (the tool cannot be
          # used).
          #
          # @see Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy#max_permission
          module MaxPermission
            extend Anthropic::Internal::Type::Enum

            ALLOW = :allow
            ASK = :ask
            BLOCKED = :blocked

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
