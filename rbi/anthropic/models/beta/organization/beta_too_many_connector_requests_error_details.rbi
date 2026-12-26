# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTooManyConnectorRequestsErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # There are more connector requests than this endpoint can read in one call, and
          # retrying will not help. The message says which filter, if any, narrows the call.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :too_many_connector_requests)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
