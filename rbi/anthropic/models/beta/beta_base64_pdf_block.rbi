# typed: strong

module Anthropic
  module Models
    BetaBase64PDFBlock = Beta::BetaBase64PDFBlock

    module Beta
      # @deprecated BetaRequestDocumentBlock should be used insated
      BetaBase64PDFBlock = Anthropic::Models::Beta::BetaRequestDocumentBlock
    end
  end
end
