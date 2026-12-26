# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginShareTarget
          extend Anthropic::Internal::Type::Union

          discriminator :type

          variant :organization, -> { Anthropic::Beta::Organization::BetaPluginTargetOrganization }

          variant :rbac_group, -> { Anthropic::Beta::Organization::BetaPluginTargetRBACGroup }

          variant :organization_member,
                  -> { Anthropic::Beta::Organization::BetaPluginTargetOrganizationMember }

          module Type
            extend Anthropic::Internal::Type::Enum

            ORGANIZATION = :organization
            RBAC_GROUP = :rbac_group
            ORGANIZATION_MEMBER = :organization_member

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup, Anthropic::Models::Beta::Organization::BetaPluginTargetOrganizationMember)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaPluginShareTarget::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :rbac_group_id The RBAC Group's ID.
          #
          #   @option args [String] :user_id The member's User ID.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup, Anthropic::Models::Beta::Organization::BetaPluginTargetOrganizationMember]
          def self.new(type:, **args)
            case type.to_sym
            when :organization
              Anthropic::Beta::Organization::BetaPluginTargetOrganization.new(**args)
            when :rbac_group
              Anthropic::Beta::Organization::BetaPluginTargetRBACGroup.new(**args)
            when :organization_member
              Anthropic::Beta::Organization::BetaPluginTargetOrganizationMember.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
