# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::Versions#create
        class VersionCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute plugin_id
          #   ID of the Plugin (prefixed `plugin_`).
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute files
          #   The version's files: one part per file, the part's filename being the file's
          #   path within the Plugin (for example `skills/review-pr/SKILL.md`), or a single
          #   `.zip` or `.plugin` archive holding them all. On the wire each part is named
          #   `files[]`, and a part named plain `files` is not read; with cURL,
          #   `-F 'files[]=@SKILL.md;filename=skills/review-pr/SKILL.md'`. The files must
          #   include the manifest, `.claude-plugin/plugin.json`.
          #
          #   @return [Array<Pathname, StringIO, IO, String, Anthropic::FilePart>]
          required :files, Anthropic::Internal::Type::ArrayOf[Anthropic::Internal::Type::FileInput]

          # @!attribute release_notes
          #   Release notes stored with the version and shown in its version history in
          #   claude.ai; up to 5,000 characters.
          #
          #   @return [String, nil]
          optional :release_notes, String

          # @!method initialize(plugin_id:, files:, release_notes: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Plugins::VersionCreateParams} for more
          #   details.
          #
          #   @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
          #
          #   @param files [Array<Pathname, StringIO, IO, String, Anthropic::FilePart>] The version's files: one part per file, the part's filename being the file's…
          #
          #   @param release_notes [String] Release notes stored with the version and shown in its version history in…
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
