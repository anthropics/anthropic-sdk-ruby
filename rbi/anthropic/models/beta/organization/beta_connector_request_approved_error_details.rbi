# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequestApprovedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The Connector Request is already approved and no member is waiting on it, so it
          # cannot be denied. Set a Connector Request Block if members should not be able to
          # ask for the connector again.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :connector_request_approved)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
