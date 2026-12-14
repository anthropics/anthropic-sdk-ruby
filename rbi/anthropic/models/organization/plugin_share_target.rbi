# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginShareTarget
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginTargetOrganization,
              Anthropic::Organization::PluginTargetRBACGroup,
              Anthropic::Organization::PluginTargetOrganizationMember
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Organization::PluginShareTarget::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ORGANIZATION =
            T.let(
              :organization,
              Anthropic::Organization::PluginShareTarget::Type::TaggedSymbol
            )
          RBAC_GROUP =
            T.let(
              :rbac_group,
              Anthropic::Organization::PluginShareTarget::Type::TaggedSymbol
            )
          ORGANIZATION_MEMBER =
            T.let(
              :organization_member,
              Anthropic::Organization::PluginShareTarget::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::PluginShareTarget::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Organization::PluginShareTarget::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Organization::PluginShareTarget::Type::OrSymbol,
            rbac_group_id: String,
            user_id: String
          ).returns(Anthropic::Organization::PluginShareTarget::Variants)
        end
        def self.new(
          type:,
          # The RBAC Group's ID.
          rbac_group_id: nil,
          # The member's User ID.
          user_id: nil
        )
        end
      end
    end
  end
end
