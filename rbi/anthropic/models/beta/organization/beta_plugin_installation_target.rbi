# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginInstallationTarget
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginTargetOrganization,
                Anthropic::Beta::Organization::BetaPluginTargetRBACGroup
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginInstallationTarget::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ORGANIZATION =
              T.let(
                :organization,
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Type::TaggedSymbol
              )
            RBAC_GROUP =
              T.let(
                :rbac_group,
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginInstallationTarget::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants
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
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Type::OrSymbol,
              rbac_group_id: String
            ).returns(
              Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants
            )
          end
          def self.new(
            type:,
            # The RBAC Group's ID.
            rbac_group_id: nil
          )
          end
        end
      end
    end
  end
end
