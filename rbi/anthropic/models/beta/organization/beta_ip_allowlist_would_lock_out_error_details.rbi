# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistWouldLockOutErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          # The address the request came from.
          sig { returns(String) }
          attr_accessor :current_ip

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The list is enforced, and the new list leaves out the address the request came
          # from.
          sig do
            params(current_ip: String, error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The address the request came from.
            current_ip:,
            error_code: :ip_allowlist_would_lock_out
          )
          end

          sig { override.returns({ current_ip: String, error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
