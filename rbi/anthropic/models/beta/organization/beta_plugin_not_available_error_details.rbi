# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginNotAvailableErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Each identifier of the request that names no Plugin available to the
          # organization, in the order sent.
          sig { returns(T::Array[String]) }
          attr_accessor :plugin_ids

          # The update adds a Plugin that is not available to the organization.
          sig do
            params(plugin_ids: T::Array[String], error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Each identifier of the request that names no Plugin available to the
            # organization, in the order sent.
            plugin_ids:,
            error_code: :plugin_not_available
          )
          end

          sig do
            override.returns(
              { error_code: Symbol, plugin_ids: T::Array[String] }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
