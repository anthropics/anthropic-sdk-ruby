# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaStopSequenceStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :stop_sequence]
        required :type, const: :stop_sequence

        # @!method initialize(type: :stop_sequence)
        #   The model wrote a stop sequence.
        #
        #   @param type [Symbol, :stop_sequence]
      end
    end

    BetaStopSequenceStopDetails = Beta::BetaStopSequenceStopDetails
  end
end
