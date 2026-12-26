# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagKeyArchivedErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key is archived. Values cannot be added to it, and a project's value for
            # it can only be removed or sent back unchanged.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :tag_key_archived)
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
