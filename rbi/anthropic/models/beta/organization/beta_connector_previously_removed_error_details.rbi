# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorPreviouslyRemovedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The organization enabled this connector earlier and has since removed it, and
          # only an owner in claude.ai can enable it again, which approves the Connector
          # Request.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :connector_previously_removed)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
