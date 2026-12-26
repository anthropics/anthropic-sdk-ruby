# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleRepositories < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle's identifier, starting with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # The repositories with read-only access, spelled and sorted like `repositories`.
              # A repository with write access is only in `repositories`.
              sig { returns(T::Array[String]) }
              attr_accessor :read_only_repositories

              # The repositories with write access. Entries of the form `owner/repo`, or
              # `owner/*` for every repository Claude's GitHub App reaches in that GitHub
              # organization, with `host/` in front on a GitHub Enterprise host. Each is spelled
              # as GitHub spells it now, and the list is sorted by code point after lowercasing.
              sig { returns(T::Array[String]) }
              attr_accessor :repositories

              sig { returns(Symbol) }
              attr_accessor :type

              # The GitHub repositories a Bundle grants Claude write access or read-only access
              # to.
              sig do
                params(
                  bundle_id: String,
                  read_only_repositories: T::Array[String],
                  repositories: T::Array[String],
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # The repositories with read-only access, spelled and sorted like `repositories`.
                # A repository with write access is only in `repositories`.
                read_only_repositories:,
                # The repositories with write access. Entries of the form `owner/repo`, or
                # `owner/*` for every repository Claude's GitHub App reaches in that GitHub
                # organization, with `host/` in front on a GitHub Enterprise host. Each is spelled
                # as GitHub spells it now, and the list is sorted by code point after lowercasing.
                repositories:,
                type: :bundle_repositories
              )
              end

              sig do
                override.returns(
                  {
                    bundle_id: String,
                    read_only_repositories: T::Array[String],
                    repositories: T::Array[String],
                    type: Symbol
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
