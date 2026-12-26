# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaIncompleteTextBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute citations
        #
        #   @return [Array<Anthropic::Models::Beta::BetaCitationCharLocation, Anthropic::Models::Beta::BetaCitationPageLocation, Anthropic::Models::Beta::BetaCitationContentBlockLocation, Anthropic::Models::Beta::BetaCitationsWebSearchResultLocation, Anthropic::Models::Beta::BetaCitationSearchResultLocation>, nil]
        required :citations,
                 -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaTextCitation] },
                 nil?: true

        # @!attribute text
        #
        #   @return [String]
        required :text, String

        # @!attribute type
        #
        #   @return [Symbol, :incomplete_text]
        required :type, const: :incomplete_text

        # @!method initialize(citations:, text:, type: :incomplete_text)
        #   @param citations [Array<Anthropic::Models::Beta::BetaCitationCharLocation, Anthropic::Models::Beta::BetaCitationPageLocation, Anthropic::Models::Beta::BetaCitationContentBlockLocation, Anthropic::Models::Beta::BetaCitationsWebSearchResultLocation, Anthropic::Models::Beta::BetaCitationSearchResultLocation>, nil]
        #   @param text [String]
        #   @param type [Symbol, :incomplete_text]
      end
    end

    BetaIncompleteTextBlock = Beta::BetaIncompleteTextBlock
  end
end
