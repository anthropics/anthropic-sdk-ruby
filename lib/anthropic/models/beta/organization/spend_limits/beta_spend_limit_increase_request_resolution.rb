# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module SpendLimits
          # How the request was resolved: `auto_approval` when it was approved automatically
          # under the organization's auto-approval setting, and `decision` for every other
          # resolution (an approve or deny call to this API, an admin's action in claude.ai,
          # or an action by Anthropic).
          module BetaSpendLimitIncreaseRequestResolution
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # The request was resolved in some way other than automatic approval: an
            # approve or deny call to this API, an admin's action in claude.ai, or an
            # action by Anthropic.
            variant :decision,
                    -> {
                      Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestDecisionResolution
                    }

            # The request was approved automatically under the organization's
            # auto-approval setting. The member's per-user limit for the request's
            # `period` was raised by a fixed amount for the rest of that period. While
            # the raise is in place, that limit's `auto_raise` field says when it
            # expires.
            variant :auto_approval,
                    -> {
                      Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution
                    }

            module Type
              extend Anthropic::Internal::Type::Enum

              DECISION = :decision
              AUTO_APPROVAL = :auto_approval

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestDecisionResolution, Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :amount The per-user limit the approval set, as a non-negative integer decimal string in
            #
            #   @option args [String] :currency ISO 4217 code of the currency of `amount` and `increase_amount`.
            #
            #   @option args [String] :increase_amount What the approval added to the limit that stopped the member, as a non-negative
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestDecisionResolution, Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution]
            def self.new(type:, **args)
              case type.to_sym
              when :decision
                Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestDecisionResolution.new(
                  **args
                )
              when :auto_approval
                Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution.new(
                  **args
                )
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
