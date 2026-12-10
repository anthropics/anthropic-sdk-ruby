# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class ProjectTagKeyRetrieveParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::ProjectTagKeyRetrieveParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the tag key (prefixed `tkey_`).
            sig { returns(String) }
            attr_accessor :project_tag_key_id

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
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the tag key (prefixed `tkey_`).
              project_tag_key_id:,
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
