# frozen_string_literal: true

module Anthropic
  module Models
    class StorageNotReadyErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :storage_not_ready]
      required :error_code, const: :storage_not_ready

      # @!method initialize(error_code: :storage_not_ready)
      #   This workspace isn't ready yet: it's still being connected to its storage. Try
      #   again in a few minutes.
      #
      #   @param error_code [Symbol, :storage_not_ready]
    end
  end
end
