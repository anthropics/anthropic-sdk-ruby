# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolConfig < Anthropic::Internal::Type::BaseModel
          # @!attribute enabled
          #
          #   @return [Boolean]
          required :enabled, Anthropic::Internal::Type::Boolean

          # @!attribute name
          #   Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
          #   `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName]
          required :name, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName }

          # @!attribute permission_policy
          #   Permission policy for tool execution.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy]
          required :permission_policy,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy }

          # @!attribute type
          #   The same value as `name`.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName]
          required :type, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName }

          # @!method initialize(enabled:, name:, permission_policy:, type:)
          #   Configuration for a specific memory tool, with every default filled in.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig} for more
          #   details.
          #
          #   @param enabled [Boolean]
          #
          #   @param name [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName] Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
          #
          #   @param permission_policy [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy] Permission policy for tool execution.
          #
          #   @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName] The same value as `name`.

          # Permission policy for tool execution.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig#permission_policy
          module PermissionPolicy
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Tool calls are automatically approved without user confirmation.
            variant :always_allow, -> { Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy }

            # Tool calls require user confirmation before execution.
            variant :always_ask, -> { Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy }

            # The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.
            variant :auto, -> { Anthropic::Beta::BetaManagedAgentsAutoPolicy }

            module Type
              extend Anthropic::Internal::Type::Enum

              ALWAYS_ALLOW = :always_allow
              ALWAYS_ASK = :always_ask
              AUTO = :auto

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy]
            def self.new(type:, **args)
              case type.to_sym
              when :always_allow
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy.new(**args)
              when :always_ask
                Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy.new(**args)
              when :auto
                Anthropic::Beta::BetaManagedAgentsAutoPolicy.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
