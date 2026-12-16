# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::TelemetryDestinations#create
      class TelemetryDestinationCreateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute endpoint_url
        #   The base URL of your collector's OTLP/HTTP endpoint, for example
        #   `https://gateway.example.com`.
        #
        #   The URL must use `https` and a hostname, not an IP address. The port, if given,
        #   must be 443. The URL must not contain a query string, a fragment, or a username
        #   and password. At most 2,048 characters.
        #
        #   A path prefix, such as `/otlp`, is allowed. Don't include the per-signal path
        #   (`/v1/traces`), because the API appends it on delivery. If your collector takes
        #   traces on another path, also set `traces.endpoint_url`.
        #
        #   @return [String]
        required :endpoint_url, String

        # @!attribute workspaces
        #   Which of the organization's workspaces the destination covers.
        #
        #   @return [Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams]
        required :workspaces, union: -> { Anthropic::Organization::TelemetryDestinationWorkspacesParams }

        # @!attribute display_name
        #   Human-readable name for the destination. Optional. 1 to 255 characters.
        #
        #   @return [String, nil]
        optional :display_name, String, nil?: true

        # @!attribute headers
        #   Request headers that the API sends with every delivery, typically your
        #   collector's authentication header (for example `authorization`).
        #
        #   The API never returns the values. Reads show only `header_names`.
        #
        #   At most 20 headers. Names are at most 128 characters. Two names can't differ
        #   only in case. Values are printable ASCII, at most 4,096 characters, and can't
        #   begin or end with a space. Names and values together are at most 16,384 bytes.
        #
        #   Reserved names are rejected, for example `host`, `cookie`, `user-agent`, and
        #   names that start with `content-`, `proxy-`, `x-forwarded-`, or `anthropic-`. For
        #   this check, `_` in a name counts as `-`.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :headers, Anthropic::Internal::Type::HashOf[String], sensitive: true

        # @!attribute traces
        #   The settings for the traces that the destination receives. If you leave it out,
        #   every setting takes its default.
        #
        #   @return [Anthropic::Models::Organization::TelemetryDestinationTracesParams, nil]
        optional :traces, -> { Anthropic::Organization::TelemetryDestinationTracesParams }, nil?: true

        # @!method initialize(endpoint_url:, workspaces:, display_name: nil, headers: nil, traces: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::TelemetryDestinationCreateParams} for more
        #   details.
        #
        #   @param endpoint_url [String] The base URL of your collector's OTLP/HTTP endpoint, for example…
        #
        #   @param workspaces [Anthropic::Models::Organization::TelemetryDestinationWorkspacesAllParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesIncludeParams, Anthropic::Models::Organization::TelemetryDestinationWorkspacesExcludeParams] Which of the organization's workspaces the destination covers.
        #
        #   @param display_name [String, nil] Human-readable name for the destination. Optional. 1 to 255 characters.
        #
        #   @param headers [Hash{Symbol=>String}] Request headers that the API sends with every delivery, typically your…
        #
        #   @param traces [Anthropic::Models::Organization::TelemetryDestinationTracesParams, nil] The settings for the traces that the destination receives.
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
