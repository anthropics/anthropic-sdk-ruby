# typed: strong

module Anthropic
  module Models
    PluginTargetOrganization = Organization::PluginTargetOrganization

    module Organization
      class PluginTargetOrganization < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginTargetOrganization,
              Anthropic::Internal::AnyHash
            )
          end

        # Every member of the organization.
        sig { returns(Symbol) }
        attr_accessor :type

        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(
          # Every member of the organization.
          type: :organization
        )
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
