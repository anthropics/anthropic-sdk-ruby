# typed: strong

module Anthropic
  module Internal
    module Type
      # @api private
      module RequestParameters
        # Options to specify HTTP behaviour for this request.
        sig { returns(Anthropic::RequestOptions) }
        attr_reader :request_options

        sig { params(request_options: Anthropic::RequestOptions::OrHash).void }
        attr_writer :request_options

        sig { params(mod: Module).void }
        def self.included(mod)
        end

        # @api private
        module Converter
          # @api private
          sig do
            params(params: T.anything, omit: Symbol).returns(
              [T.anything, Anthropic::Internal::AnyHash]
            )
          end
          def dump_request(params, *omit)
          end
        end
      end
    end
  end
end
