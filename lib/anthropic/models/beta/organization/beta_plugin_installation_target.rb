# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginInstallationTarget
          extend Anthropic::Internal::Type::Union

          discriminator :type

          variant :organization, -> { Anthropic::Beta::Organization::BetaPluginTargetOrganization }

          variant :rbac_group, -> { Anthropic::Beta::Organization::BetaPluginTargetRBACGroup }

          module Type
            extend Anthropic::Internal::Type::Enum

            ORGANIZATION = :organization
            RBAC_GROUP = :rbac_group

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaPluginInstallationTarget::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :rbac_group_id The RBAC Group's ID.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup]
          def self.new(type:, **args)
            case type.to_sym
            when :organization
              Anthropic::Beta::Organization::BetaPluginTargetOrganization.new(**args)
            when :rbac_group
              Anthropic::Beta::Organization::BetaPluginTargetRBACGroup.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
