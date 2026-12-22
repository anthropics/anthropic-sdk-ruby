# typed: strong

module Anthropic
  module Models
    BetaResumptionEnabled = Beta::BetaResumptionEnabled

    module Beta
      class BetaResumptionEnabled < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionEnabled,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The token in `stop_details.resumption` of the response that this request
        # continues.
        sig { returns(T.nilable(String)) }
        attr_accessor :token

        # Pause the turn at a limit.
        sig do
          params(token: T.nilable(String), type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # The token in `stop_details.resumption` of the response that this request
          # continues.
          token: nil,
          type: :enabled
        )
        end

        sig { override.returns({ type: Symbol, token: T.nilable(String) }) }
        def to_hash
        end
      end
    end
  end
end
