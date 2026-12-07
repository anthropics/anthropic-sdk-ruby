# frozen_string_literal: true

module Anthropic
  module Internal
    module Type
      # @api private
      module RequestParameters
        # @!attribute request_options
        # Options to specify HTTP behaviour for this request.
        #
        #   @return [Anthropic::RequestOptions, Hash{Symbol=>Object}]

        # @param mod [Module]
        def self.included(mod)
          raise ArgumentError.new(mod) unless mod <= Anthropic::Internal::Type::BaseModel

          mod.optional(:request_options, Anthropic::RequestOptions)
        end

        # @api private
        module Converter
          # @api private
          #
          # @param params [Object]
          # @param omit [Symbol]
          #
          # @return [Array(Object, Hash{Symbol=>Object})]
          def dump_request(params, *omit)
            state = {can_retry: true}
            case (dumped = dump(params, state: state))
            in Hash
              options = Anthropic::Internal::Util.coerce_hash!(dumped[:request_options]).to_h
              request_options = state.fetch(:can_retry) ? options : {**options, max_retries: 0}
              [dumped.except(:request_options, *omit), request_options]
            else
              [dumped, nil]
            end
          end
        end
      end
    end
  end
end
