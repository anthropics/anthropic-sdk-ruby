# typed: strong

module Anthropic
  module Models
    module Organization
      class PluginMarketplaceValidateArchiveParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginMarketplaceValidateArchiveParams,
              Anthropic::Internal::AnyHash
            )
          end

        # A .zip of the marketplace directory (its contents at the root, or wrapped in one
        # folder as a Git host's download produces), sent as a file part with a filename;
        # DEFLATE- or STORE-compressed, at most 32 MB. A part sent without a filename, a
        # second archive part, or any other form field is a 400; a larger archive is
        # a 413.
        sig { returns(Anthropic::Internal::FileInput) }
        attr_accessor :archive

        sig do
          params(
            archive: Anthropic::Internal::FileInput,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # A .zip of the marketplace directory (its contents at the root, or wrapped in one
          # folder as a Git host's download produces), sent as a file part with a filename;
          # DEFLATE- or STORE-compressed, at most 32 MB. A part sent without a filename, a
          # second archive part, or any other form field is a 400; a larger archive is
          # a 413.
          archive:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              archive: Anthropic::Internal::FileInput,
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
