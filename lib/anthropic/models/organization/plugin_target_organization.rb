# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class PluginTargetOrganization < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #   Every member of the organization.
        #
        #   @return [Symbol, :organization]
        required :type, const: :organization

        # @!method initialize(type: :organization)
        #   @param type [Symbol, :organization] Every member of the organization.
      end
    end

    PluginTargetOrganization = Organization::PluginTargetOrganization
  end
end
