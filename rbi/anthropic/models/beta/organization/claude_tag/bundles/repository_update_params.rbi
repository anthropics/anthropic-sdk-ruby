# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class RepositoryUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::RepositoryUpdateParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle's identifier, starting with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # The whole list of repositories with read-only access. Each entry the update adds
              # has the form `owner/repo`. Order and letter case are ignored. At most 1,000
              # distinct entries when the update adds one. Null or an empty list clears it.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :read_only_repositories

              # The whole list, in the forms a read returns. Order and letter case are ignored.
              # At most 1,000 distinct entries when the update adds one. Null or an empty list
              # clears it.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :repositories

              # This endpoint is in beta: requests must send
              # `experimental-claude-tag-2026-10-21` in this header.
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
                  bundle_id: String,
                  read_only_repositories: T.nilable(T::Array[String]),
                  repositories: T.nilable(T::Array[String]),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # The whole list of repositories with read-only access. Each entry the update adds
                # has the form `owner/repo`. Order and letter case are ignored. At most 1,000
                # distinct entries when the update adds one. Null or an empty list clears it.
                read_only_repositories: nil,
                # The whole list, in the forms a read returns. Order and letter case are ignored.
                # At most 1,000 distinct entries when the update adds one. Null or an empty list
                # clears it.
                repositories: nil,
                # This endpoint is in beta: requests must send
                # `experimental-claude-tag-2026-10-21` in this header.
                betas: nil,
                request_options: {}
              )
              end

              sig do
                override.returns(
                  {
                    bundle_id: String,
                    read_only_repositories: T.nilable(T::Array[String]),
                    repositories: T.nilable(T::Array[String]),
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
