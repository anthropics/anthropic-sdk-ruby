# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaUnknownTagKeyErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # A key in `tags` does not exactly match the name of one of the organization's tag
            # keys (case-sensitive).
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :unknown_tag_key)
            end

            sig { override.returns({ error_code: Symbol }) }
            def to_hash
            end
          end
        end
      end
    end
  end
end
