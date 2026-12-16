# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # Which of the organization's workspaces a telemetry destination covers, as a
      # create or update request sets it.
      module TelemetryDestinationWorkspacesParams
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # Cover every workspace of the organization. Doesn't take `workspace_ids`.
        #
        # An update that sets `all` empties the destination's workspace list.
        variant :all, -> { Anthropic::Organization::TelemetryDestinationWorkspacesAllParams }

        # Cover only the workspaces on the list.
        variant :include, -> { Anthropic::Organization::TelemetryDestinationWorkspacesIncludeParams }

        # Cover every workspace of the organization except the workspaces on the list.
        variant :exclude, -> { Anthropic::Organization::TelemetryDestinationWorkspacesExcludeParams }

        module Type
          extend Anthropic::Internal::Type::Enum

          ALL = :all
          INCLUDE = :include
          EXCLUDE = :exclude

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationWorkspacesParams} for more
        # details.
        #
        # @param type [Symbol, Anthropic::Models::Organization::TelemetryDestinationWorkspacesParams::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Array<String>] :workspace_ids The IDs of the workspaces on the destination's list (`wrkspc_...`).
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams]
        def self.new(type:, **args)
          case type.to_sym
          when :all
            Anthropic::Organization::TelemetryDestinationWorkspacesAllParams.new(**args)
          when :include
            Anthropic::Organization::TelemetryDestinationWorkspacesIncludeParams.new(**args)
          when :exclude
            Anthropic::Organization::TelemetryDestinationWorkspacesExcludeParams.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
