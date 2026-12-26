# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistRangeTooBroadErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The range, normalized.
          sig { returns(String) }
          attr_accessor :ip_range

          # The shortest prefix accepted for the range's IP version.
          sig { returns(Integer) }
          attr_accessor :min_prefix_length

          # A range the request adds is broader than the API accepts.
          sig do
            params(
              ip_range: String,
              min_prefix_length: Integer,
              error_code: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The range, normalized.
            ip_range:,
            # The shortest prefix accepted for the range's IP version.
            min_prefix_length:,
            error_code: :ip_allowlist_range_too_broad
          )
          end

          sig do
            override.returns(
              {
                error_code: Symbol,
                ip_range: String,
                min_prefix_length: Integer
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
