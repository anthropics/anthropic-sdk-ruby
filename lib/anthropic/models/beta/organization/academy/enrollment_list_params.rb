# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          # @see Anthropic::Resources::Beta::Organization::Academy::Enrollments#list
          class EnrollmentListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute limit
            #   Number of items to return per page.
            #
            #   Defaults to `20`. Ranges from `1` to `1000`.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute order
            #   Sort direction. Defaults to `desc`, newest first.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::Order, nil]
            optional :order, enum: -> { Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order }

            # @!attribute order_by
            #   Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
            #   timestamp are sorted by `id`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::OrderBy, nil]
            optional :order_by,
                     enum: -> { Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy }

            # @!attribute page
            #   Optionally set to the `next_page` token from the previous response.
            #
            #   @return [String, nil]
            optional :page, String, nil?: true

            # @!attribute updated_at_gt
            #   Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #   You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            #   enrollments updated slightly before the timestamp.
            #
            #   @return [Time, nil]
            optional :updated_at_gt, Time, nil?: true

            # @!attribute updated_at_gte
            #   Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #   You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            #   enrollments updated slightly before the timestamp.
            #
            #   @return [Time, nil]
            optional :updated_at_gte, Time, nil?: true

            # @!attribute updated_at_lt
            #   Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #   You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            #   enrollments updated slightly before the timestamp.
            #
            #   @return [Time, nil]
            optional :updated_at_lt, Time, nil?: true

            # @!attribute updated_at_lte
            #   Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #   You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            #   enrollments updated slightly before the timestamp.
            #
            #   @return [Time, nil]
            optional :updated_at_lte, Time, nil?: true

            # @!attribute betas
            #   Optional header to specify the beta version(s) you want to use.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(limit: nil, order: nil, order_by: nil, page: nil, updated_at_gt: nil, updated_at_gte: nil, updated_at_lt: nil, updated_at_lte: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams} for more
            #   details.
            #
            #   @param limit [Integer] Number of items to return per page.
            #
            #   @param order [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::Order] Sort direction. Defaults to `desc`, newest first.
            #
            #   @param order_by [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::OrderBy] Timestamp field to sort by. Defaults to `created_at`.
            #
            #   @param page [String, nil] Optionally set to the `next_page` token from the previous response.
            #
            #   @param updated_at_gt [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #
            #   @param updated_at_gte [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #
            #   @param updated_at_lt [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #
            #   @param updated_at_lte [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

            # Sort direction. Defaults to `desc`, newest first.
            module Order
              extend Anthropic::Internal::Type::Enum

              ASC = :asc
              DESC = :desc

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
            # timestamp are sorted by `id`.
            module OrderBy
              extend Anthropic::Internal::Type::Enum

              CREATED_AT = :created_at
              UPDATED_AT = :updated_at

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
