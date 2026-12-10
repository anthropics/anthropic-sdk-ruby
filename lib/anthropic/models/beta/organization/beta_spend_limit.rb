# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::SpendLimits#retrieve
        class BetaSpendLimit < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique tagged ID of the spend limit (`spl_...`).
          #
          #   @return [String]
          required :id, String

          # @!attribute amount
          #   Limit amount as a non-negative integer decimal string in the minor unit of
          #   `currency` (cents for USD): "50000" is $500.00. `null` means no numeric cap is
          #   configured at this scope — see the effective report for whether a limit applies.
          #
          #   @return [String, nil]
          required :amount, String, nil?: true

          # @!attribute auto_raise
          #   Read-only. The automatic raise on this limit, or `null` if it has none. Only a
          #   Claude Enterprise member's per-user limit can have one. The raise is set when
          #   the member's spend-limit increase request is approved automatically, and
          #   Anthropic reverts the limit some time after the raise's `expires_at`. Setting
          #   the limit to a different amount before the revert, through this API or in
          #   claude.ai, ends the raise for good: this field becomes `null` and the limit is
          #   not reverted, even if a later write sets the raised amount again. Setting the
          #   same amount leaves the raise in place, and the limit still reverts. A later
          #   period's automatic approval can start a new raise on the same limit.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaise, nil]
          required :auto_raise, -> { Anthropic::Beta::Organization::BetaSpendLimitAutoRaise }, nil?: true

          # @!attribute created_at
          #   RFC 3339 datetime at which the spend limit was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute currency
          #   ISO 4217 code of the organization's billing currency; the unit for `amount`.
          #
          #   @return [String]
          required :currency, String

          # @!attribute is_enabled
          #   Read-only. `false` when extra usage is switched off for this organization
          #   (`organization` limit); `amount` is kept and applies again when it's switched
          #   back on. Always `true` for other limits.
          #
          #   @return [Boolean]
          required :is_enabled, Anthropic::Internal::Type::Boolean

          # @!attribute period
          #   Length of the window the limit resets over. `amount` caps spend within each
          #   period.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaSpendLimitPeriod]
          required :period, enum: -> { Anthropic::Beta::Organization::BetaSpendLimitPeriod }

          # @!attribute scope
          #   What the limit applies to. A tagged union on `type`; each variant carries the
          #   identifier for its scope.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaSpendLimitUserScope, Anthropic::Models::Beta::Organization::BetaSpendLimitSeatTierScope, Anthropic::Models::Beta::Organization::BetaSpendLimitRBACGroupScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationServiceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationScope, Anthropic::Models::Beta::Organization::BetaSpendLimitWorkspaceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitUsageTierScope]
          required :scope, union: -> { Anthropic::Beta::Organization::BetaSpendLimit::Scope }

          # @!attribute type
          #   Object type. Always `spend_limit`.
          #
          #   @return [Symbol, :spend_limit]
          required :type, const: :spend_limit

          # @!attribute updated_at
          #   RFC 3339 datetime at which the spend limit was last modified.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, amount:, auto_raise:, created_at:, currency:, is_enabled:, period:, scope:, updated_at:, type: :spend_limit)
          #   A configured spend limit: a cap on metered spend for one scope and period.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaSpendLimit} for more details.
          #
          #   @param id [String] Unique tagged ID of the spend limit (`spl_...`).
          #
          #   @param amount [String, nil] Limit amount as a non-negative integer decimal string in the minor unit of
          #
          #   @param auto_raise [Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaise, nil] Read-only. The automatic raise on this limit, or `null` if it has none. Only a C
          #
          #   @param created_at [Time] RFC 3339 datetime at which the spend limit was created.
          #
          #   @param currency [String] ISO 4217 code of the organization's billing currency; the unit for `amount`.
          #
          #   @param is_enabled [Boolean] Read-only. `false` when extra usage is switched off for this organization (
          #
          #   @param period [Symbol, Anthropic::Models::Beta::Organization::BetaSpendLimitPeriod] Length of the window the limit resets over. `amount` caps spend within each peri
          #
          #   @param scope [Anthropic::Models::Beta::Organization::BetaSpendLimitUserScope, Anthropic::Models::Beta::Organization::BetaSpendLimitSeatTierScope, Anthropic::Models::Beta::Organization::BetaSpendLimitRBACGroupScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationServiceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationScope, Anthropic::Models::Beta::Organization::BetaSpendLimitWorkspaceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitUsageTierScope] What the limit applies to. A tagged union on `type`; each variant carries the id
          #
          #   @param updated_at [Time] RFC 3339 datetime at which the spend limit was last modified.
          #
          #   @param type [Symbol, :spend_limit] Object type. Always `spend_limit`.

          # What the limit applies to. A tagged union on `type`; each variant carries the
          # identifier for its scope.
          #
          # @see Anthropic::Models::Beta::Organization::BetaSpendLimit#scope
          module Scope
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Scope selecting a single member of the organization.
            variant :user, -> { Anthropic::Beta::Organization::BetaSpendLimitUserScope }

            variant :seat_tier, -> { Anthropic::Beta::Organization::BetaSpendLimitSeatTierScope }

            variant :rbac_group, -> { Anthropic::Beta::Organization::BetaSpendLimitRBACGroupScope }

            variant :organization_service,
                    -> { Anthropic::Beta::Organization::BetaSpendLimitOrganizationServiceScope }

            variant :organization, -> { Anthropic::Beta::Organization::BetaSpendLimitOrganizationScope }

            # Scope selecting one workspace of a Claude Console organization.
            variant :workspace, -> { Anthropic::Beta::Organization::BetaSpendLimitWorkspaceScope }

            # Scope of the monthly spend cap Anthropic sets for a Claude Console
            # organization from its usage tier, or a higher cap Anthropic granted the
            # organization. Read-only; its `created_at` and `updated_at` are the
            # organization's creation time, so `amount` can change while `updated_at` stays
            # the same.
            variant :usage_tier, -> { Anthropic::Beta::Organization::BetaSpendLimitUsageTierScope }

            module Type
              extend Anthropic::Internal::Type::Enum

              USER = :user
              SEAT_TIER = :seat_tier
              RBAC_GROUP = :rbac_group
              ORGANIZATION_SERVICE = :organization_service
              ORGANIZATION = :organization
              WORKSPACE = :workspace
              USAGE_TIER = :usage_tier

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Organization::BetaSpendLimitUserScope, Anthropic::Models::Beta::Organization::BetaSpendLimitSeatTierScope, Anthropic::Models::Beta::Organization::BetaSpendLimitRBACGroupScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationServiceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationScope, Anthropic::Models::Beta::Organization::BetaSpendLimitWorkspaceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitUsageTierScope)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaSpendLimit::Scope::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :user_id Tagged ID of the member the spend limit applies to.
            #
            #   @option args [String] :seat_tier
            #
            #   @option args [String] :rbac_group_id
            #
            #   @option args [String] :service
            #
            #   @option args [String] :workspace_id Tagged ID of the workspace the spend limit applies to.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Organization::BetaSpendLimitUserScope, Anthropic::Models::Beta::Organization::BetaSpendLimitSeatTierScope, Anthropic::Models::Beta::Organization::BetaSpendLimitRBACGroupScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationServiceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitOrganizationScope, Anthropic::Models::Beta::Organization::BetaSpendLimitWorkspaceScope, Anthropic::Models::Beta::Organization::BetaSpendLimitUsageTierScope]
            def self.new(type:, **args)
              case type.to_sym
              when :user
                Anthropic::Beta::Organization::BetaSpendLimitUserScope.new(**args)
              when :seat_tier
                Anthropic::Beta::Organization::BetaSpendLimitSeatTierScope.new(**args)
              when :rbac_group
                Anthropic::Beta::Organization::BetaSpendLimitRBACGroupScope.new(**args)
              when :organization_service
                Anthropic::Beta::Organization::BetaSpendLimitOrganizationServiceScope.new(**args)
              when :organization
                Anthropic::Beta::Organization::BetaSpendLimitOrganizationScope.new(**args)
              when :workspace
                Anthropic::Beta::Organization::BetaSpendLimitWorkspaceScope.new(**args)
              when :usage_tier
                Anthropic::Beta::Organization::BetaSpendLimitUsageTierScope.new(**args)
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
