# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequestDeniedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The Connector Request was denied and no member is waiting on it, so it cannot be
          # approved. Enable the connector in claude.ai's settings, or remove any Connector
          # Request Block and approve after a member asks again.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :connector_request_denied)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
