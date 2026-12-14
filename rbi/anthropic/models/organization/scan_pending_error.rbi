# typed: strong

module Anthropic
  module Models
    module Organization
      # The content scan of the version in `plugin_version_id` is still running. Retry
      # once the scan finishes.
      class ScanPendingError < Anthropic::Errors::ConflictError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Organization::ScanPendingErrorDetails) }
        def details
        end
      end
    end
  end
end
