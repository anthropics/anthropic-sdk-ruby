# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::RBACGroups#delete
        class BetaDeletedRBACGroup < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `rbac_group_id` instead; `id` always has the same value.
          #
          #   ID of the RBAC Group.
          #
          #   @return [String]
          required :id, String

          # @!attribute rbac_group_id
          #   ID of the RBAC Group.
          #
          #   @return [String]
          required :rbac_group_id, String

          # @!attribute type
          #   Deleted object type.
          #
          #   For RBAC Groups, this is always `"rbac_group_deleted"`.
          #
          #   @return [Symbol, :rbac_group_deleted]
          required :type, const: :rbac_group_deleted

          # @!method initialize(id:, rbac_group_id:, type: :rbac_group_deleted)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaDeletedRBACGroup} for more details.
          #
          #   @param id [String] ID of the RBAC Group.
          #
          #   @param rbac_group_id [String] ID of the RBAC Group.
          #
          #   @param type [Symbol, :rbac_group_deleted] Deleted object type.
        end
      end
    end
  end
end
