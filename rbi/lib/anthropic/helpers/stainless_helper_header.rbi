# typed: strong

module Anthropic
  module Helpers
    module StainlessHelperHeader
      HEADER = T.let("x-stainless-helper", String)

      AUTO_RESUME_MIDDLEWARE = T.let("auto-resume-middleware", String)

      BETA_TOOL_RUNNER = T.let("BetaToolRunner", String)

      FALLBACK_REFUSAL_MIDDLEWARE = T.let("fallback-refusal-middleware", String)

      MESSAGE_THREAD = T.let("message-thread", String)

      class << self
        sig do
          params(
            headers: T::Hash[T.any(String, Symbol), T.untyped],
            value: String
          ).returns(String)
        end
        def merged_value(headers, value)
        end

        sig do
          params(headers: T::Hash[String, String], value: String).returns(
            T::Boolean
          )
        end
        def helper?(headers, value)
        end
      end
    end
  end
end
