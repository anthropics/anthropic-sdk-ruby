# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorToolPolicy < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorToolPolicy,
                Anthropic::Internal::AnyHash
              )
            end

          # The most a member may choose for the tool: `allow` (Claude calls it without
          # asking), `ask` (the member approves each call) or `blocked` (the tool cannot be
          # used).
          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol
            )
          end
          attr_accessor :max_permission

          # The tool's name, or `*` for the connector-wide default.
          sig { returns(String) }
          attr_accessor :tool_name

          # The most that members may allow for one tool, set by an owner. The `*` entry
          # applies to tools without their own entry.
          sig do
            params(
              max_permission:
                Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::OrSymbol,
              tool_name: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The most a member may choose for the tool: `allow` (Claude calls it without
            # asking), `ask` (the member approves each call) or `blocked` (the tool cannot be
            # used).
            max_permission:,
            # The tool's name, or `*` for the connector-wide default.
            tool_name:
          )
          end

          sig do
            override.returns(
              {
                max_permission:
                  Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol,
                tool_name: String
              }
            )
          end
          def to_hash
          end

          # The most a member may choose for the tool: `allow` (Claude calls it without
          # asking), `ask` (the member approves each call) or `blocked` (the tool cannot be
          # used).
          module MaxPermission
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol
              )
            ASK =
              T.let(
                :ask,
                Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol
              )
            BLOCKED =
              T.let(
                :blocked,
                Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnectorToolPolicy::MaxPermission::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
