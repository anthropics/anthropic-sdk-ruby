# frozen_string_literal: true

module Anthropic
  module Helpers
    # Single source of truth for the `x-stainless-helper` telemetry header — the
    # key, the closed value vocabulary shared across SDKs, and the comma-append
    # merge.
    #
    # @api private
    module StainlessHelperHeader
      # Telemetry header naming the SDK helper(s) a request came from. Always
      # this lowercase form; header lookups are case-insensitive but a single
      # canonical casing keeps every call site greppable.
      HEADER = "x-stainless-helper"

      # Closed value vocabulary. Existing values keep their original spellings —
      # telemetry consumers match on them, so renames lose history. New tags are
      # hyphenated lowercase.
      AUTO_RESUME_MIDDLEWARE = "auto-resume-middleware"
      BETA_TOOL_RUNNER = "BetaToolRunner"
      FALLBACK_REFUSAL_MIDDLEWARE = "fallback-refusal-middleware"
      MESSAGE_THREAD = "message-thread"

      class << self
        # The {HEADER} value to set after appending `value` to whatever is
        # already present in `headers` — existing tags keep their position, the
        # new tag goes at the end, duplicates are dropped, joined as one
        # comma-separated string. The new tag is merged into the existing value
        # rather than replacing it, because a second header line or a clobbered
        # value loses data.
        #
        # @param headers [Hash{String => String}]
        # @param value [String]
        # @return [String]
        def merged_value(headers, value)
          (tags(headers) + [value]).uniq.join(", ")
        end

        # @param headers [Hash{String => String}]
        # @param value [String]
        # @return [Boolean]
        def helper?(headers, value) = tags(headers).include?(value)

        private

        def tags(headers)
          headers
            .filter_map { |k, v| v if k.to_s.casecmp?(HEADER) }
            .flat_map { _1.to_s.split(",") }
            .map(&:strip)
            .reject(&:empty?)
        end
      end
    end
  end
end
