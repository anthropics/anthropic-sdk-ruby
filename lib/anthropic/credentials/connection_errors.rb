# frozen_string_literal: true

module Anthropic
  module Credentials
    # @api private
    module ConnectionErrors
      # Of `SystemCallError`, only what a socket raises: a credentials file that cannot be read raises the rest.
      DROPPED = [
        Errno::ECONNABORTED,
        Errno::ECONNREFUSED,
        Errno::ECONNRESET,
        Errno::EHOSTUNREACH,
        Errno::ENETUNREACH,
        Errno::EPIPE,
        Errno::ETIMEDOUT,
        IOError,
        Net::HTTPBadResponse,
        Net::HTTPHeaderSyntaxError,
        OpenSSL::SSL::SSLError,
        SocketError,
        Timeout::Error
      ].freeze
      private_constant :DROPPED

      # Raises the dropped connection of a credentials request as the SDK's connection error, whichever library sent
      # the request and however it wrapped the error.
      #
      # @param url [URI::Generic]
      #
      # @raise [Anthropic::Errors::APIConnectionError]
      # @return [Object] what the block returns
      def self.wrap(url)
        yield
      rescue StandardError => e
        chain = Enumerator.produce(e, &:cause).take_while { !_1.nil? }
        dropped = chain.find { |error| DROPPED.any? { error.is_a?(_1) } }
        raise if dropped.nil?

        timeout = dropped.is_a?(Timeout::Error)
        error = timeout ? Anthropic::Errors::APITimeoutError : Anthropic::Errors::APIConnectionError
        raise error.new(url: url, message: "Credentials request failed: #{dropped.message}")
      end
    end
  end
end
