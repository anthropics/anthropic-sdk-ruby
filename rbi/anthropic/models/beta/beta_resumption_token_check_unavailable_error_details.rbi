# typed: strong

module Anthropic
  module Models
    BetaResumptionTokenCheckUnavailableErrorDetails =
      Beta::BetaResumptionTokenCheckUnavailableErrorDetails

    module Beta
      class BetaResumptionTokenCheckUnavailableErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The server cannot check `resumption.token`, for a temporary reason. The token
        # stays usable. Send the same request again.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :resumption_token_check_unavailable)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
