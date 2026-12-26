# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class ProjectTagKeyListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::ProjectTagKeyListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # Whether to include archived tag keys. Defaults to `false`.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :include_archived

            sig { params(include_archived: T::Boolean).void }
            attr_writer :include_archived

            # Number of items to return per page.
            #
            # Defaults to `20`. Ranges from `1` to `1000`.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # Cursor from the previous response's `next_page`. Send it with the same
            # `include_archived` as that request. Otherwise, the request returns `400`.
            sig { returns(T.nilable(String)) }
            attr_accessor :page

            # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
            # this header.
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
                include_archived: T::Boolean,
                limit: Integer,
                page: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Whether to include archived tag keys. Defaults to `false`.
              include_archived: nil,
              # Number of items to return per page.
              #
              # Defaults to `20`. Ranges from `1` to `1000`.
              limit: nil,
              # Cursor from the previous response's `next_page`. Send it with the same
              # `include_archived` as that request. Otherwise, the request returns `400`.
              page: nil,
              # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              # this header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  include_archived: T::Boolean,
                  limit: Integer,
                  page: T.nilable(String),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
