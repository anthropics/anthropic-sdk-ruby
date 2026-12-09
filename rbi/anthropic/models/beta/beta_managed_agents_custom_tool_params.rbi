# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsCustomToolParams = Beta::BetaManagedAgentsCustomToolParams

    module Beta
      class BetaManagedAgentsCustomToolParams < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsCustomToolParams,
              Anthropic::Internal::AnyHash
            )
          end

        # Description of what the tool does, shown to the agent to help it decide when to
        # use the tool.
        sig { returns(String) }
        attr_accessor :description

        # JSON Schema defining the expected input parameters for the tool.
        sig { returns(Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema) }
        attr_reader :input_schema

        sig do
          params(
            input_schema:
              Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash
          ).void
        end
        attr_writer :input_schema

        # Unique name for the tool. 1-128 characters; letters, digits, underscores, and
        # hyphens.
        sig { returns(String) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :type

        # Permission policy for this tool, evaluated by the server for each call. The
        # decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
        # event. On allow the client runs the tool and sends `user.custom_tool_result`. On
        # ask the client first answers with `user.tool_confirmation` naming the event id
        # and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
        # for the same id. On deny the client does not run the tool: the server closes the
        # call with an error result itself, any result the client sends for that id has no
        # effect, and the agent continues. Defaults to always_allow.
        sig do
          returns(
            T.nilable(
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy
              )
            )
          )
        end
        attr_accessor :permission_policy

        # A custom tool that the API client runs rather than the agent. Calls reach the
        # client as `agent.custom_tool_use` events, and each event says what the client
        # does next. The tool's `permission_policy` sets how the server decides each call:
        # it allows the call (`always_allow`), asks for a `user.tool_confirmation` first
        # (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).
        sig do
          params(
            description: String,
            input_schema:
              Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash,
            name: String,
            permission_policy:
              T.nilable(
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                )
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Description of what the tool does, shown to the agent to help it decide when to
          # use the tool.
          description:,
          # JSON Schema defining the expected input parameters for the tool.
          input_schema:,
          # Unique name for the tool. 1-128 characters; letters, digits, underscores, and
          # hyphens.
          name:,
          # Permission policy for this tool, evaluated by the server for each call. The
          # decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
          # event. On allow the client runs the tool and sends `user.custom_tool_result`. On
          # ask the client first answers with `user.tool_confirmation` naming the event id
          # and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
          # for the same id. On deny the client does not run the tool: the server closes the
          # call with an error result itself, any result the client sends for that id has no
          # effect, and the agent continues. Defaults to always_allow.
          permission_policy: nil,
          type: :custom
        )
        end

        sig do
          override.returns(
            {
              description: String,
              input_schema:
                Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema,
              name: String,
              type: Symbol,
              permission_policy:
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                    Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                    Anthropic::Beta::BetaManagedAgentsAutoPolicy
                  )
                )
            }
          )
        end
        def to_hash
        end

        # Permission policy for this tool, evaluated by the server for each call. The
        # decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
        # event. On allow the client runs the tool and sends `user.custom_tool_result`. On
        # ask the client first answers with `user.tool_confirmation` naming the event id
        # and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
        # for the same id. On deny the client does not run the tool: the server closes the
        # call with an error result itself, any result the client sends for that id has no
        # effect, and the agent continues. Defaults to always_allow.
        module PermissionPolicy
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALWAYS_ALLOW =
              T.let(
                :always_allow,
                Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type::TaggedSymbol
              )
            ALWAYS_ASK =
              T.let(
                :always_ask,
                Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type::TaggedSymbol
              )
            AUTO =
              T.let(
                :auto,
                Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Type::OrSymbol
            ).returns(
              Anthropic::Beta::BetaManagedAgentsCustomToolParams::PermissionPolicy::Variants
            )
          end
          def self.new(type:)
          end
        end
      end
    end
  end
end
