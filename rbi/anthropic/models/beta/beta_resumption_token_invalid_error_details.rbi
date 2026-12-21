# typed: strong

module Anthropic
  module Models
    BetaResumptionTokenInvalidErrorDetails =
      Beta::BetaResumptionTokenInvalidErrorDetails

    module Beta
      class BetaResumptionTokenInvalidErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # `resumption.token` is malformed or was not issued by Anthropic. Send the token
        # from the paused response, unchanged.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :resumption_token_invalid)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
