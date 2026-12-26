# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # Whether the agent can keep working and respond to messages while its tool calls
      # run. Open union: clients must tolerate unknown variants.
      module BetaManagedAgentsSessionAsyncTools
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The agent can keep working while its tool calls run.
        variant :enabled, -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabled }

        # The agent waits for the results of its tool calls before resuming work.
        variant :disabled, -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabled }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncTools::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabled.new(**args)
          when :disabled
            Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabled.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaManagedAgentsSessionAsyncTools = Beta::BetaManagedAgentsSessionAsyncTools
  end
end
