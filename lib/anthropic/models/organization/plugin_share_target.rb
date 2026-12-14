# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module PluginShareTarget
        extend Anthropic::Internal::Type::Union

        discriminator :type

        variant :organization, -> { Anthropic::Organization::PluginTargetOrganization }

        variant :rbac_group, -> { Anthropic::Organization::PluginTargetRBACGroup }

        variant :organization_member, -> { Anthropic::Organization::PluginTargetOrganizationMember }

        module Type
          extend Anthropic::Internal::Type::Enum

          ORGANIZATION = :organization
          RBAC_GROUP = :rbac_group
          ORGANIZATION_MEMBER = :organization_member

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup, Anthropic::Models::Organization::PluginTargetOrganizationMember)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Organization::PluginShareTarget::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :rbac_group_id The RBAC Group's ID.
        #
        #   @option args [String] :user_id The member's User ID.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup, Anthropic::Models::Organization::PluginTargetOrganizationMember]
        def self.new(type:, **args)
          case type.to_sym
          when :organization
            Anthropic::Organization::PluginTargetOrganization.new(**args)
          when :rbac_group
            Anthropic::Organization::PluginTargetRBACGroup.new(**args)
          when :organization_member
            Anthropic::Organization::PluginTargetOrganizationMember.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
