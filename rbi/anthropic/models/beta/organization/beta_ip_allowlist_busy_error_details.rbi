# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistBusyErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Other changes to the organization were in progress, so nothing was saved. Repeat
          # the request.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :ip_allowlist_busy)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
