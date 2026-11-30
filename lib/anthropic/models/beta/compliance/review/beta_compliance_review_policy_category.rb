# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Compliance
        module Review
          # Anthropic's label for why messages were flagged. `radnuc` is radiological or
          # nuclear weapons, `cgw` is conventional weapons, `mgw` is military-grade weapons
          # systems, `io` is influence operations, and `frontier_llm` is use of the model to
          # accelerate frontier AI research and development in restricted ways. `benign`
          # means reviewed and found within acceptable use, and `undetermined` means that
          # the reviewed records do not support a category judgment. New values can appear,
          # so accept a value that you don't know.
          module BetaComplianceReviewPolicyCategory
            extend Anthropic::Internal::Type::Enum

            CYBER = :cyber
            BIO = :bio
            CHEM = :chem
            RADNUC = :radnuc
            CGW = :cgw
            MGW = :mgw
            IO = :io
            FRAUD = :fraud
            VIOLENT_EXTREMISM = :violent_extremism
            SURVEILLANCE = :surveillance
            HUMAN_EXPLOITATION = :human_exploitation
            SELF_HARM = :self_harm
            ADULT_CONTENT = :adult_content
            REASONING_EXTRACTION = :reasoning_extraction
            FRONTIER_LLM = :frontier_llm
            COMPROMISED_KEY = :compromised_key
            BENIGN = :benign
            OTHER = :other
            UNDETERMINED = :undetermined

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
