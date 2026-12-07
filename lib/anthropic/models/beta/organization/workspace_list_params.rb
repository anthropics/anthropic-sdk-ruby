# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::Workspaces#list
        class WorkspaceListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute after_id
          #   ID of the object to use as a cursor for pagination. When provided, returns the
          #   page of results immediately after this object.
          #
          #   @return [String, nil]
          optional :after_id, String

          # @!attribute before_id
          #   ID of the object to use as a cursor for pagination. When provided, returns the
          #   page of results immediately before this object.
          #
          #   @return [String, nil]
          optional :before_id, String

          # @!attribute ids
          #   Only the Workspaces with these IDs, at most 100. `include_archived` and
          #   `include_default` still apply, and IDs of Workspaces the caller can't list are
          #   left out.
          #
          #   @return [Array<String>, nil]
          optional :ids, Anthropic::Internal::Type::ArrayOf[String]

          # @!attribute include_archived
          #   Whether to include Workspaces that have been archived in the response
          #
          #   @return [Boolean, nil]
          optional :include_archived, Anthropic::Internal::Type::Boolean

          # @!attribute include_default
          #   Whether to include the organization's default Workspace in the response
          #
          #   @return [Boolean, nil]
          optional :include_default, Anthropic::Internal::Type::Boolean

          # @!attribute limit
          #   Number of items to return per page.
          #
          #   Defaults to `20`. Ranges from `1` to `1000`.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute user_profile_ids
          #   Only the Workspaces with one of these user profiles (`uprof_...`) attached. At
          #   most 10 IDs. `before_id` isn't accepted with this filter; page forward with
          #   `after_id`.
          #
          #   @return [Array<String>, nil]
          optional :user_profile_ids, Anthropic::Internal::Type::ArrayOf[String]

          # @!attribute betas
          #   Optional. Send `efs-2026-10-01` in this header to use this endpoint's beta
          #   features: additional parameters, accepted values and response fields.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(after_id: nil, before_id: nil, ids: nil, include_archived: nil, include_default: nil, limit: nil, user_profile_ids: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::WorkspaceListParams} for more details.
          #
          #   @param after_id [String] ID of the object to use as a cursor for pagination. When provided, returns the p
          #
          #   @param before_id [String] ID of the object to use as a cursor for pagination. When provided, returns the p
          #
          #   @param ids [Array<String>] Only the Workspaces with these IDs, at most 100. `include_archived` and
          #
          #   @param include_archived [Boolean] Whether to include Workspaces that have been archived in the response
          #
          #   @param include_default [Boolean] Whether to include the organization's default Workspace in the response
          #
          #   @param limit [Integer] Number of items to return per page.
          #
          #   @param user_profile_ids [Array<String>] Only the Workspaces with one of these user profiles (`uprof_...`) attached. At m
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional. Send `efs-2026-10-01` in this header to use this endpoint's beta featu
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
