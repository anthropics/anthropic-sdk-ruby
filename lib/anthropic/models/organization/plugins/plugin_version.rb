# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::Versions#create
        class PluginVersion < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   The version's ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute components
          #   What the version contains; null when not enumerated.
          #
          #   @return [Array<Anthropic::Models::Organization::PluginComponent>, nil]
          required :components,
                   -> { Anthropic::Internal::Type::ArrayOf[Anthropic::Organization::PluginComponent] },
                   nil?: true

          # @!attribute content_scan
          #   This version's content scan; null when it has not been scanned.
          #
          #   @return [Anthropic::Models::Organization::PluginContentScan, nil]
          required :content_scan, -> { Anthropic::Organization::PluginContentScan }, nil?: true

          # @!attribute created_at
          #   RFC 3339.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by
          #   Who uploaded this version; null when not recorded.
          #
          #   @return [Anthropic::Models::Organization::PluginUserActor, Anthropic::Models::Organization::PluginAPIActor, nil]
          required :created_by, union: -> { Anthropic::Organization::PluginActor }, nil?: true

          # @!attribute description
          #   The manifest's description; null when it declares none. The value can be longer
          #   than 500 characters, the limit on `description` in an uploaded manifest. A
          #   description that the manifest takes from a `SKILL.md` is cut to its first 500
          #   characters. So if the manifest's description is the first 500 characters of
          #   exactly one distinct skill `description` in `components`, that skill
          #   `description` is returned instead.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute display_name
          #   The manifest's display name; null when it declares none.
          #
          #   @return [String, nil]
          required :display_name, String, nil?: true

          # @!attribute manifest_version
          #   The manifest's `version`, normalized for display: one leading `v` or `V` is
          #   dropped, and the result is returned only if it is 1 to 64 characters, starts
          #   with a digit, and uses only ASCII letters, digits, `.`, `+`, and `-`; otherwise
          #   `null`. For example, `"v1.4.0"` is returned as `"1.4.0"`, and `"latest"` as
          #   `null`. For a synchronized plugin, the `version` of its `marketplace.json` entry
          #   can take the place of the manifest's `version`. It is also `null` for a version
          #   stored before claude.ai began recording this field (August 2026).
          #
          #   @return [String, nil]
          required :manifest_version, String, nil?: true

          # @!attribute plugin_id
          #   The Plugin's ID.
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute reach
          #   How far the version reaches: `remote`, `privileged`, `contained`, or `null`, as
          #   defined on the Plugin's `reach`.
          #
          #   @return [Symbol, Anthropic::Models::Organization::PluginReach, nil]
          required :reach, enum: -> { Anthropic::Organization::PluginReach }, nil?: true

          # @!attribute release_notes
          #   As supplied with the upload; null when none were supplied.
          #
          #   @return [String, nil]
          required :release_notes, String, nil?: true

          # @!attribute type
          #   Always `plugin_version`.
          #
          #   @return [Symbol, :plugin_version]
          required :type, const: :plugin_version

          # @!method initialize(id:, components:, content_scan:, created_at:, created_by:, description:, display_name:, manifest_version:, plugin_id:, reach:, release_notes:, type: :plugin_version)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Plugins::PluginVersion} for more details.
          #
          #   @param id [String] The version's ID.
          #
          #   @param components [Array<Anthropic::Models::Organization::PluginComponent>, nil] What the version contains; null when not enumerated.
          #
          #   @param content_scan [Anthropic::Models::Organization::PluginContentScan, nil] This version's content scan; null when it has not been scanned.
          #
          #   @param created_at [Time] RFC 3339.
          #
          #   @param created_by [Anthropic::Models::Organization::PluginUserActor, Anthropic::Models::Organization::PluginAPIActor, nil] Who uploaded this version; null when not recorded.
          #
          #   @param description [String, nil] The manifest's description; null when it declares none.
          #
          #   @param display_name [String, nil] The manifest's display name; null when it declares none.
          #
          #   @param manifest_version [String, nil] The manifest's `version`, normalized for display: one leading `v` or `V` is…
          #
          #   @param plugin_id [String] The Plugin's ID.
          #
          #   @param reach [Symbol, Anthropic::Models::Organization::PluginReach, nil] How far the version reaches: `remote`, `privileged`, `contained`, or `null`, as…
          #
          #   @param release_notes [String, nil] As supplied with the upload; null when none were supplied.
          #
          #   @param type [Symbol, :plugin_version] Always `plugin_version`.
        end
      end

      PluginVersion = Plugins::PluginVersion
    end
  end
end
