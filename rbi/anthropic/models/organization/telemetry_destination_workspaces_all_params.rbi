# typed: strong

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationWorkspacesAllParams < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationWorkspacesAllParams,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # Cover every workspace of the organization. Doesn't take `workspace_ids`.
        #
        # An update that sets `all` empties the destination's workspace list.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :all)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
