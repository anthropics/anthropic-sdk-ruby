# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolConfigParams < Anthropic::Internal::Type::BaseModel
          # @!attribute name
          #   The memory tool this entry configures. At most one entry per tool.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName]
          required :name, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName }

          # @!attribute enabled
          #   Whether this tool is enabled and available to Claude. Overrides the
          #   default_config setting.
          #
          #   @return [Boolean, nil]
          optional :enabled, Anthropic::Internal::Type::Boolean, nil?: true

          # @!attribute permission_policy
          #   Permission policy for this tool. Overrides the default_config setting.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil]
          optional :permission_policy,
                   union: -> {
                     Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy
                   },
                   nil?: true

          # @!attribute type
          #   Optional. Must equal `name`.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName, nil]
          optional :type, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName }

          # @!method initialize(name:, enabled: nil, permission_policy: nil, type: nil)
          #   Configuration override for a specific memory tool.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams} for
          #   more details.
          #
          #   @param name [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName] The memory tool this entry configures. At most one entry per tool.
          #
          #   @param enabled [Boolean, nil] Whether this tool is enabled and available to Claude. Overrides the default_conf
          #
          #   @param permission_policy [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil] Permission policy for this tool. Overrides the default_config setting.
          #
          #   @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolName] Optional. Must equal `name`.

          # Permission policy for this tool. Overrides the default_config setting.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams#permission_policy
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
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type, String]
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
