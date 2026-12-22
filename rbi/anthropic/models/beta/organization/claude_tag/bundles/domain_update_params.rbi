# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class DomainUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::DomainUpdateParams,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle's identifier, starting with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # The Bundle Domain's identifier, starting with `apr_`.
              sig { returns(String) }
              attr_accessor :domain_id

              # What happens to those requests.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock
                    )
                  )
                )
              end
              attr_reader :action

              sig do
                params(
                  action:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock::OrHash
                    )
                ).void
              end
              attr_writer :action

              # The requests to cover.
              sig do
                returns(
                  T.nilable(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate
                  )
                )
              end
              attr_reader :match

              sig do
                params(
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate::OrHash
                ).void
              end
              attr_writer :match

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
                  domain_id: String,
                  action:
                    T.any(
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow::OrHash,
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock::OrHash
                    ),
                  match:
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate::OrHash,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle's identifier, starting with `capp_`.
                bundle_id:,
                # The Bundle Domain's identifier, starting with `apr_`.
                domain_id:,
                # What happens to those requests.
                action: nil,
                # The requests to cover.
                match: nil,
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
                    domain_id: String,
                    action:
                      T.any(
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow,
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock
                      ),
                    match:
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate,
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
