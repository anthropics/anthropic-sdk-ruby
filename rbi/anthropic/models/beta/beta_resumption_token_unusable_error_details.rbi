# typed: strong

module Anthropic
  module Models
    BetaResumptionTokenUnusableErrorDetails =
      Beta::BetaResumptionTokenUnusableErrorDetails

    module Beta
      class BetaResumptionTokenUnusableErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The request could not continue from `resumption.token`. To start a new turn,
        # remove the token and the blocks you appended, or on a Thread, create a new
        # Thread.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :resumption_token_unusable)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
