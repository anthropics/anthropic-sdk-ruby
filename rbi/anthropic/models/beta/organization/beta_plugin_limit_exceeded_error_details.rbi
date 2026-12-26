# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The update adds an entry, and the list would hold more distinct entries than the
          # limit.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :plugin_limit_exceeded)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
