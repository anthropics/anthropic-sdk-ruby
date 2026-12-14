# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module PluginOwner
        extend Anthropic::Internal::Type::Union

        discriminator :type

        variant :organization, -> { Anthropic::Organization::PluginOwnerOrganization }

        variant :user, -> { Anthropic::Organization::PluginOwnerUser }

        module Type
          extend Anthropic::Internal::Type::Enum

          ORGANIZATION = :organization
          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::PluginOwnerOrganization, Anthropic::Models::Organization::PluginOwnerUser)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # @param type [Symbol, Anthropic::Models::Organization::PluginOwner::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :user_id The member's User ID.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::PluginOwnerOrganization, Anthropic::Models::Organization::PluginOwnerUser]
        def self.new(type:, **args)
          case type.to_sym
          when :organization
            Anthropic::Organization::PluginOwnerOrganization.new(**args)
          when :user
            Anthropic::Organization::PluginOwnerUser.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
