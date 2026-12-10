# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Workspaces
          # @see Anthropic::Resources::Beta::Organization::Workspaces::RateLimits#update
          class BetaWorkspaceRateLimit < Anthropic::Internal::Type::BaseModel
            # @!attribute group
            #   The rate-limit group this entry's limits apply to.
            #
            #   @return [Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitModelGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitBatchGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitFilesGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitSkillsGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup]
            required :group,
                     union: -> { Anthropic::Beta::Organization::Workspaces::BetaWorkspaceRateLimit::Group }

            # @!attribute limits
            #   The workspace's limiter values for this group. By default only the limiter types
            #   with a workspace-level override are listed. With `include_inherited` set to
            #   `true`, the limiter types the workspace inherits from the organization are
            #   listed too, each marked by `source`.
            #
            #   @return [Array<Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimitValue>]
            required :limits,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         Anthropic::Beta::Organization::Workspaces::BetaWorkspaceRateLimitValue
                       ]
                     }

            # @!attribute models
            #   Model names this entry's limits apply to, including aliases. `null` when
            #   `group.type` is not `"model_group"`. The list covers the models this workspace
            #   has access to, so it can differ between workspaces.
            #
            #   @return [Array<String>, nil]
            required :models, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute rate_limit_id
            #   The `id` of the organization's RateLimit entry this entry applies to.
            #
            #   @return [String]
            required :rate_limit_id, String

            # @!attribute type
            #   Object type. Always `workspace_rate_limit` for workspace rate-limit entries.
            #
            #   @return [Symbol, :workspace_rate_limit]
            required :type, const: :workspace_rate_limit

            # @!attribute workspace_id
            #   ID of the Workspace this entry applies to.
            #
            #   @return [String]
            required :workspace_id, String

            # @!method initialize(group:, limits:, models:, rate_limit_id:, workspace_id:, type: :workspace_rate_limit)
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimit} for
            #   more details.
            #
            #   @param group [Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitModelGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitBatchGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitFilesGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitSkillsGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup] The rate-limit group this entry's limits apply to.
            #
            #   @param limits [Array<Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimitValue>] The workspace's limiter values for this group. By default only the limiter types
            #
            #   @param models [Array<String>, nil] Model names this entry's limits apply to, including aliases. `null` when
            #
            #   @param rate_limit_id [String] The `id` of the organization's RateLimit entry this entry applies to.
            #
            #   @param workspace_id [String] ID of the Workspace this entry applies to.
            #
            #   @param type [Symbol, :workspace_rate_limit] Object type. Always `workspace_rate_limit` for workspace rate-limit entries.

            # The rate-limit group this entry's limits apply to.
            #
            # @see Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimit#group
            module Group
              extend Anthropic::Internal::Type::Union

              discriminator :type

              variant :model_group, -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitModelGroup }

              variant :batch, -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitBatchGroup }

              variant :token_count,
                      -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup }

              variant :files, -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitFilesGroup }

              variant :skills, -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitSkillsGroup }

              variant :web_search,
                      -> { Anthropic::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup }

              module Type
                extend Anthropic::Internal::Type::Enum

                MODEL_GROUP = :model_group
                BATCH = :batch
                TOKEN_COUNT = :token_count
                FILES = :files
                SKILLS = :skills
                WEB_SEARCH = :web_search

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitModelGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitBatchGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitFilesGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitSkillsGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimit::Group}
              # for more details.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Organization::Workspaces::BetaWorkspaceRateLimit::Group::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String] :id Opaque identifier of the rate-limit group (for example,
              #
              #   @option args [String] :display_name Human-readable name of the model group (for example, `Claude Sonnet 4.x`). For d
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitModelGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitBatchGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitFilesGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitSkillsGroup, Anthropic::Models::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup]
              def self.new(type:, **args)
                case type.to_sym
                when :model_group
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitModelGroup.new(**args)
                when :batch
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitBatchGroup.new(**args)
                when :token_count
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitTokenCountGroup.new(**args)
                when :files
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitFilesGroup.new(**args)
                when :skills
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitSkillsGroup.new(**args)
                when :web_search
                  Anthropic::Beta::Organization::BetaOrganizationRateLimitWebSearchGroup.new(**args)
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
end
