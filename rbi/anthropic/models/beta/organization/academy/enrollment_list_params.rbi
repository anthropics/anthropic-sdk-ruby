# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class EnrollmentListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # Number of items to return per page.
            #
            # Defaults to `20`. Ranges from `1` to `1000`.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # Sort direction. Defaults to `desc`, newest first.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::OrSymbol
                )
              )
            end
            attr_reader :order

            sig do
              params(
                order:
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::OrSymbol
              ).void
            end
            attr_writer :order

            # Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
            # timestamp are sorted by `id`.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::OrSymbol
                )
              )
            end
            attr_reader :order_by

            sig do
              params(
                order_by:
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::OrSymbol
              ).void
            end
            attr_writer :order_by

            # Optionally set to the `next_page` token from the previous response.
            sig { returns(T.nilable(String)) }
            attr_accessor :page

            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            sig { returns(T.nilable(Time)) }
            attr_accessor :updated_at_gt

            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            sig { returns(T.nilable(Time)) }
            attr_accessor :updated_at_gte

            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            sig { returns(T.nilable(Time)) }
            attr_accessor :updated_at_lt

            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            sig { returns(T.nilable(Time)) }
            attr_accessor :updated_at_lte

            # Optional header to specify the beta version(s) you want to use.
            sig do
              returns(
                T.nilable(
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                )
              )
            end
            attr_reader :betas

            sig do
              params(
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

            sig do
              params(
                limit: Integer,
                order:
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::OrSymbol,
                order_by:
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::OrSymbol,
                page: T.nilable(String),
                updated_at_gt: T.nilable(Time),
                updated_at_gte: T.nilable(Time),
                updated_at_lt: T.nilable(Time),
                updated_at_lte: T.nilable(Time),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Number of items to return per page.
              #
              # Defaults to `20`. Ranges from `1` to `1000`.
              limit: nil,
              # Sort direction. Defaults to `desc`, newest first.
              order: nil,
              # Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
              # timestamp are sorted by `id`.
              order_by: nil,
              # Optionally set to the `next_page` token from the previous response.
              page: nil,
              # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
              # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
              # enrollments updated slightly before the timestamp.
              updated_at_gt: nil,
              # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
              # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
              # enrollments updated slightly before the timestamp.
              updated_at_gte: nil,
              # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
              # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
              # enrollments updated slightly before the timestamp.
              updated_at_lt: nil,
              # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
              # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
              # enrollments updated slightly before the timestamp.
              updated_at_lte: nil,
              # Optional header to specify the beta version(s) you want to use.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  limit: Integer,
                  order:
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::OrSymbol,
                  order_by:
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::OrSymbol,
                  page: T.nilable(String),
                  updated_at_gt: T.nilable(Time),
                  updated_at_gte: T.nilable(Time),
                  updated_at_lt: T.nilable(Time),
                  updated_at_lte: T.nilable(Time),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions
                }
              )
            end
            def to_hash
            end

            # Sort direction. Defaults to `desc`, newest first.
            module Order
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ASC =
                T.let(
                  :asc,
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::TaggedSymbol
                )
              DESC =
                T.let(
                  :desc,
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::Order::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
            # timestamp are sorted by `id`.
            module OrderBy
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREATED_AT =
                T.let(
                  :created_at,
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::TaggedSymbol
                )
              UPDATED_AT =
                T.let(
                  :updated_at,
                  Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::Academy::EnrollmentListParams::OrderBy::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end
      end
    end
  end
end
