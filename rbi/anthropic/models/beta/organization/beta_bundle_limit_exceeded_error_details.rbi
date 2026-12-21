# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBundleLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The organization has reached the limit on Bundles.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :bundle_limit_exceeded)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
