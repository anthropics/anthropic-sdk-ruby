# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsCustomToolParams < Anthropic::Internal::Type::BaseModel
        # @!attribute description
        #   Description of what the tool does, shown to the agent to help it decide when to
        #   use the tool.
        #
        #   @return [String]
        required :description, String

        # @!attribute input_schema
        #   JSON Schema defining the expected input parameters for the tool.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsCustomToolInputSchema]
        required :input_schema, -> { Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema }

        # @!attribute name
        #   Unique name for the tool. 1-128 characters; letters, digits, underscores, and
        #   hyphens.
        #
        #   @return [String]
        required :name, String

        # @!attribute type
        #
        #   @return [Symbol, :custom]
        required :type, const: :custom

        # @!attribute permission_policy
        #   Permission policy for this tool, evaluated by the server for each call. The
        #   decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
        #   event. On allow the client runs the tool and sends `user.custom_tool_result`. On
        #   ask the client first answers with `user.tool_confirmation` naming the event id
        #   and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
        #   for the same id. On deny the client does not run the tool: the server closes the
        #   call with an error result itself, any result the client sends for that id has no
        #   effect, and the agent continues. Defaults to always_allow.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil]
        optional :permission_policy,
                 union: -> { Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy },
                 nil?: true

        # @!method initialize(description:, input_schema:, name:, permission_policy: nil, type: :custom)
        #   A custom tool that the API client runs rather than the agent. Calls reach the
        #   client as `agent.custom_tool_use` events, and each event says what the client
        #   does next. The tool's `permission_policy` sets how the server decides each call:
        #   it allows the call (`always_allow`), asks for a `user.tool_confirmation` first
        #   (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams} for more details.
        #
        #   @param description [String] Description of what the tool does, shown to the agent to help it decide when to
        #
        #   @param input_schema [Anthropic::Models::Beta::BetaManagedAgentsCustomToolInputSchema] JSON Schema defining the expected input parameters for the tool.
        #
        #   @param name [String] Unique name for the tool. 1-128 characters; letters, digits, underscores, and hy
        #
        #   @param permission_policy [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAlwaysAskPolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil] Permission policy for this tool, evaluated by the server for each call. The deci
        #
        #   @param type [Symbol, :custom]

        # Permission policy for this tool, evaluated by the server for each call. The
        # decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
        # event. On allow the client runs the tool and sends `user.custom_tool_result`. On
        # ask the client first answers with `user.tool_confirmation` naming the event id
        # and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
        # for the same id. On deny the client does not run the tool: the server closes the
        # call with an error result itself, any result the client sends for that id has no
        # effect, and the agent continues. Defaults to always_allow.
        #
        # @see Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams#permission_policy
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
          # @param type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type, String]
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

    BetaManagedAgentsCustomToolParams = Beta::BetaManagedAgentsCustomToolParams
  end
end
