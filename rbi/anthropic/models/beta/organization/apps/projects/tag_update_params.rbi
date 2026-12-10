# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module Projects
            class TagUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::Apps::Projects::TagUpdateParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # ID of the project. Treat it as an opaque string. These endpoints don't list
              # projects. To get the ID, see
              # [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
              sig { returns(String) }
              attr_accessor :claude_project_id

              # Changes to merge into the project's tags, at most 64 tag keys. Each name must
              # match a tag key's `key` exactly, including letter case. A string of 1 to 256
              # characters sets or replaces the tag key's value, and `null` removes it. Tag keys
              # that you don't name keep their values, and `{}` changes nothing.
              sig { returns(T::Hash[Symbol, T.nilable(String)]) }
              attr_accessor :tags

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
                  claude_project_id: String,
                  tags: T::Hash[Symbol, T.nilable(String)],
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # ID of the project. Treat it as an opaque string. These endpoints don't list
                # projects. To get the ID, see
                # [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
                claude_project_id:,
                # Changes to merge into the project's tags, at most 64 tag keys. Each name must
                # match a tag key's `key` exactly, including letter case. A string of 1 to 256
                # characters sets or replaces the tag key's value, and `null` removes it. Tag keys
                # that you don't name keep their values, and `{}` changes nothing.
                tags:,
                # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
                # this header.
                betas: nil,
                request_options: {}
              )
              end

              sig do
                override.returns(
                  {
                    claude_project_id: String,
                    tags: T::Hash[Symbol, T.nilable(String)],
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
