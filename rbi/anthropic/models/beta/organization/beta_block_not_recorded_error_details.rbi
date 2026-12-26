# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBlockNotRecordedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The members waiting on the connector were denied, but the Connector Request
          # Block could not be recorded. Repeat the request to finish.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :block_not_recorded)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
