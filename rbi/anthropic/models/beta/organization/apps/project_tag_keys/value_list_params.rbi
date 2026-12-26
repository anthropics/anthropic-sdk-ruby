# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module ProjectTagKeys
            class ValueListParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::Apps::ProjectTagKeys::ValueListParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # ID of the tag key (prefixed `tkey_`).
              sig { returns(String) }
              attr_accessor :project_tag_key_id

              # Whether to include archived values. Defaults to `false`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :include_archived

              sig { params(include_archived: T::Boolean).void }
              attr_writer :include_archived

              # Number of items to return per page.
              #
              # Defaults to `20`. Ranges from `1` to `100`.
              sig { returns(T.nilable(Integer)) }
              attr_reader :limit

              sig { params(limit: Integer).void }
              attr_writer :limit

              # Cursor from the previous response's `next_page`. Send it with the same
              # `include_archived` and `prefix` as that request. Otherwise, the request returns
              # `400`.
              sig { returns(T.nilable(String)) }
              attr_accessor :page

              # Only return values that begin with this text, ignoring letter case. Must be 1 to
              # 256 characters.
              sig { returns(T.nilable(String)) }
              attr_accessor :prefix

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
                  project_tag_key_id: String,
                  include_archived: T::Boolean,
                  limit: Integer,
                  page: T.nilable(String),
                  prefix: T.nilable(String),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # ID of the tag key (prefixed `tkey_`).
                project_tag_key_id:,
                # Whether to include archived values. Defaults to `false`.
                include_archived: nil,
                # Number of items to return per page.
                #
                # Defaults to `20`. Ranges from `1` to `100`.
                limit: nil,
                # Cursor from the previous response's `next_page`. Send it with the same
                # `include_archived` and `prefix` as that request. Otherwise, the request returns
                # `400`.
                page: nil,
                # Only return values that begin with this text, ignoring letter case. Must be 1 to
                # 256 characters.
                prefix: nil,
                # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
                # this header.
                betas: nil,
                request_options: {}
              )
              end

              sig do
                override.returns(
                  {
                    project_tag_key_id: String,
                    include_archived: T::Boolean,
                    limit: Integer,
                    page: T.nilable(String),
                    prefix: T.nilable(String),
                    betas:
                      T::Array[
                        T.any(Anthropic::AnthropicBeta::OrSymbol, String)
                      ],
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
end
