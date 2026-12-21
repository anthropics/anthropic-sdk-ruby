# frozen_string_literal: true

module Anthropic
  module Helpers
    # @api private
    module Resumption
      class << self
        # @param reply [Anthropic::Models::Beta::BetaMessage]
        #
        # @return [String, nil]
        def token(reply)
          case reply.stop_details&.deep_to_h
          in {resumption: {type: :available | "available", token:}}
            token
          else
            nil
          end
        end

        # @param params [Hash{Symbol=>Object}]
        #
        # @return [Boolean]
        def sends_token?(params) = given(params).key?(:token)

        # @param params [Hash{Symbol=>Object}]
        #
        # @return [Boolean]
        def enabled?(params) = given(params)[:type] == "enabled"

        # @param reply [Anthropic::Models::Beta::BetaMessage]
        #
        # @param params [Hash{Symbol=>Object}]
        #
        # @return [Hash{Symbol=>Object}, nil] the `resumption` param to send, or `nil` to keep the given one
        def to_resume(reply, params)
          resumption = given(params)
          return nil unless params[:compaction].nil? && [{}, {type: "enabled"}].include?(resumption)

          case token(reply)
          in String => token
            {type: :enabled, token:}
          in nil if reply.stop_reason == :pause_turn && (resumption.any? || !reply.stop_details.nil?)
            {type: :disabled}
          else
            nil
          end
        end

        # @param given [Anthropic::Models::Beta::BetaContainerParams, Hash{Symbol=>Object}, String, nil]
        #
        # @param id [String]
        #
        # @param keep_id [Boolean]
        #
        # @return [Anthropic::Models::Beta::BetaContainerParams, Hash{Symbol=>Object}, String]
        def container(given, id, keep_id: false)
          return given if keep_id && (given.is_a?(String) || given.to_h.transform_keys(&:to_sym)[:id])
          return id if given.nil? || given.is_a?(String)

          {**given.to_h.transform_keys(&:to_sym), id:}
        end

        # @param messages [Array<Anthropic::Models::Beta::BetaMessageParam, Hash{Symbol=>Object}>]
        #
        # @return [Array<Hash{Symbol=>Object}>]
        def join_last_turn(messages)
          messages = messages.map do
            Anthropic::Internal::Type::Converter.dump(Anthropic::Models::Beta::BetaMessageParam, _1)
          end
          turn = messages.reverse_each.take_while { _1[:role].to_s == "assistant" }.reverse
          content = turn.flat_map { blocks(_1[:content]) }
          earlier = messages.take(messages.length - turn.length)
          content.empty? ? earlier : [*earlier, {role: :assistant, content:}]
        end

        # @param content [Array<Object>, String]
        #
        # @return [Array<Object>]
        def blocks(content)
          return content unless content.is_a?(String)

          content.empty? ? [] : [{type: :text, text: content}]
        end

        # @param value [Object]
        #
        # @param contents [Hash{Anthropic::FilePart=>String}]
        #
        # @return [Object]
        def read_files(value, contents = {})
          case value
          in Hash then value.transform_values { read_files(_1, contents) }.freeze
          in Array then value.map { read_files(_1, contents) }.freeze
          in Anthropic::FilePart then contents[value] ||= JSON.parse(value.to_json).freeze
          else value
          end
        end

        private

        def given(params) = JSON.parse(params[:resumption].to_json, symbolize_names: true).to_h.compact
      end
    end
  end
end
