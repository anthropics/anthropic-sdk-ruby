# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class SpendLimitAutoRaise < Anthropic::Internal::Type::BaseModel
        # @!attribute expires_at
        #   RFC 3339 datetime at which the raise expires: the start of the limit's next
        #   period. The limit keeps the raised amount until Anthropic reverts it some time
        #   later, so this can be in the past.
        #
        #   @return [Time]
        required :expires_at, Time

        # @!attribute reverts_to
        #   What the revert does: restore the member's earlier per-user amount, or remove
        #   this limit so an inherited one applies again.
        #
        #   @return [Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToInherited]
        required :reverts_to, union: -> { Anthropic::Organization::SpendLimitAutoRaiseRevertsTo }

        # @!attribute spend_limit_increase_request_id
        #   Tagged ID (`slir_...`) of the spend-limit increase request whose automatic
        #   approval set this limit.
        #
        #   @return [String]
        required :spend_limit_increase_request_id, String

        # @!method initialize(expires_at:, reverts_to:, spend_limit_increase_request_id:)
        #   An automatic raise on a per-user limit, set when a member's spend-limit increase
        #   request was approved automatically. Anthropic reverts the limit some time after
        #   `expires_at`, unless it is set to a different amount first.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::SpendLimitAutoRaise} for more details.
        #
        #   @param expires_at [Time] RFC 3339 datetime at which the raise expires: the start of the limit's next peri
        #
        #   @param reverts_to [Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToInherited] What the revert does: restore the member's earlier per-user amount, or remove th
        #
        #   @param spend_limit_increase_request_id [String] Tagged ID (`slir_...`) of the spend-limit increase request whose automatic appro
      end
    end
  end
end
