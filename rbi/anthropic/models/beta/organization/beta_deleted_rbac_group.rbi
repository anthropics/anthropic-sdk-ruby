# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDeletedRBACGroup < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDeletedRBACGroup,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `rbac_group_id` instead; `id` always has the same value.
          #
          # ID of the RBAC Group.
          sig { returns(String) }
          attr_accessor :id

          # ID of the RBAC Group.
          sig { returns(String) }
          attr_accessor :rbac_group_id

          # Deleted object type.
          #
          # For RBAC Groups, this is always `"rbac_group_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, rbac_group_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the RBAC Group.
            id:,
            # ID of the RBAC Group.
            rbac_group_id:,
            # Deleted object type.
            #
            # For RBAC Groups, this is always `"rbac_group_deleted"`.
            type: :rbac_group_deleted
          )
          end

          sig do
            override.returns(
              { id: String, rbac_group_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
