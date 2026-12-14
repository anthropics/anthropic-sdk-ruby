# typed: strong

module Anthropic
  module Models
    module Organization
      class DeletedPlugin < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::DeletedPlugin,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use `plugin_id` instead; `id` always has the same value.
        #
        # The deleted Plugin's ID.
        sig { returns(String) }
        attr_accessor :id

        # The deleted Plugin's ID.
        sig { returns(String) }
        attr_accessor :plugin_id

        # Always `plugin_deleted`.
        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(id: String, plugin_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # The deleted Plugin's ID.
          id:,
          # The deleted Plugin's ID.
          plugin_id:,
          # Always `plugin_deleted`.
          type: :plugin_deleted
        )
        end

        sig do
          override.returns({ id: String, plugin_id: String, type: Symbol })
        end
        def to_hash
        end
      end
    end
  end
end
