# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # Whether the agent can keep working and respond to messages while its tool calls
      # run.
      module BetaManagedAgentsSessionAsyncToolsParams
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The agent can keep working while its tool calls run.
        variant :enabled, -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams }

        # The agent waits for the results of its tool calls before resuming work.
        variant :disabled, -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams.new(**args)
          when :disabled
            Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaManagedAgentsSessionAsyncToolsParams = Beta::BetaManagedAgentsSessionAsyncToolsParams
  end
end
