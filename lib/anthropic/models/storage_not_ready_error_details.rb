# frozen_string_literal: true

module Anthropic
  module Models
    class StorageNotReadyErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :storage_not_ready]
      required :error_code, const: :storage_not_ready

      # @!method initialize(error_code: :storage_not_ready)
      #   This workspace's storage isn't ready. Try again in a minute. If it still isn't
      #   ready after 10 minutes, check its status under Storage destinations in the
      #   Claude Console, then contact your Anthropic account team.
      #
      #   @param error_code [Symbol, :storage_not_ready]
    end
  end
end
