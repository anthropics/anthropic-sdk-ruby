# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorUnavailableErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The connector cannot be enabled for the organization, through this API or in
          # claude.ai: for example, the connector directory no longer lists it or does not
          # offer it to the organization. Deny the Connector Request so that the members
          # waiting on it are answered.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :connector_unavailable)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
