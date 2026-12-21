# typed: strong

module Anthropic
  module Models
    BetaResumptionRequestChangedErrorDetails =
      Beta::BetaResumptionRequestChangedErrorDetails

    module Beta
      class BetaResumptionRequestChangedErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionRequestChangedErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The request differs from the paused request in a field that it must keep, or the
        # blocks you appended are not the complete blocks returned before the pause. The
        # message names the first field that differs. Send the same value, or the complete
        # blocks.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :resumption_request_changed)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
