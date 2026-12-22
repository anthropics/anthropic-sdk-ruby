# typed: strong

module Anthropic
  module Models
    BetaResumptionTokenRequiredErrorDetails =
      Beta::BetaResumptionTokenRequiredErrorDetails

    module Beta
      class BetaResumptionTokenRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # With `resumption` enabled, only a token can continue this response. Send the
        # token from the paused response. If it has no token, start a new turn or disable
        # `resumption`.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :resumption_token_required)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
