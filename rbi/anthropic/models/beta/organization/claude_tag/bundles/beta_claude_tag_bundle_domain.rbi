# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomain < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle Domain's identifier. Starts with `apr_`.
              sig { returns(String) }
              attr_accessor :id

              # What happens to those requests.
              sig do
                returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction::Variants
                )
              end
              attr_accessor :action

              # The Bundle's identifier. Starts with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # Time the Bundle Domain was created.
              sig { returns(Time) }
              attr_accessor :created_at

              # The requests it covers.
              sig do
                returns(
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch
                )
              end
              attr_reader :match

              sig do
                params(
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch::OrHash
                ).void
              end
              attr_writer :match

              # True when this API cannot update or delete the Bundle Domain.
              sig { returns(T::Boolean) }
              attr_accessor :read_only

              sig { returns(Symbol) }
              attr_accessor :type

              # Time of the last change to the Bundle Domain.
              sig { returns(Time) }
              attr_accessor :updated_at

              # A network rule of a Bundle. It allows or blocks requests in the sessions that
              # can use the Bundle.
              sig do
                params(
                  id: String,
                  action:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock::OrHash
                    ),
                  bundle_id: String,
                  created_at: Time,
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch::OrHash,
                  read_only: T::Boolean,
                  updated_at: Time,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle Domain's identifier. Starts with `apr_`.
                id:,
                # What happens to those requests.
                action:,
                # The Bundle's identifier. Starts with `capp_`.
                bundle_id:,
                # Time the Bundle Domain was created.
                created_at:,
                # The requests it covers.
                match:,
                # True when this API cannot update or delete the Bundle Domain.
                read_only:,
                # Time of the last change to the Bundle Domain.
                updated_at:,
                type: :bundle_domain
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    action:
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction::Variants,
                    bundle_id: String,
                    created_at: Time,
                    match:
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
                    read_only: T::Boolean,
                    type: Symbol,
                    updated_at: Time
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
