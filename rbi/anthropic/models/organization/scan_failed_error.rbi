# typed: strong

module Anthropic
  module Models
    module Organization
      # The version in `plugin_version_id` did not pass its content scan, so it cannot
      # be served.
      class ScanFailedError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Organization::ScanFailedErrorDetails) }
        def details
        end
      end
    end
  end
end
