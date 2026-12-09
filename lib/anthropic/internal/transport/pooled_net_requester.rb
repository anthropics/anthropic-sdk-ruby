# frozen_string_literal: true

module Anthropic
  module Internal
    module Transport
      # @api private
      class PooledNetRequester
        extend Anthropic::Internal::Util::SorbetRuntimeSupport

        # from the golang stdlib
        # https://github.com/golang/go/blob/c8eced8580028328fde7c03cbfcb720ce15b2358/src/net/http/transport.go#L49
        KEEP_ALIVE_TIMEOUT = 30

        DEFAULT_MAX_CONNECTIONS = [Etc.nprocessors, 99].max

        @cert_store_mutex = Mutex.new

        class << self
          # @api private
          #
          # The system CA bundle costs a few milliseconds and about 1 MB to load, so clients share one
          # store, built on first use rather than at load time so that `SSL_CERT_FILE`/`SSL_CERT_DIR` set
          # after `require` still apply.
          #
          # @return [OpenSSL::X509::Store]
          def default_cert_store
            @cert_store_mutex.synchronize do
              @default_cert_store ||= OpenSSL::X509::Store.new.tap(&:set_default_paths)
            end
          end

          # @api private
          #
          # @param cert_store [OpenSSL::X509::Store]
          # @param url [URI::Generic]
          # @param proxy [URI::Generic, nil]
          #
          # @return [Net::HTTP]
          def connect(cert_store:, url:, proxy: nil)
            port =
              case [url.port, url.scheme]
              in [Integer, _]
                url.port
              in [nil, "http" | "ws"]
                Net::HTTP.http_default_port
              in [nil, "https" | "wss"]
                Net::HTTP.https_default_port
              end

            conn =
              if proxy.nil?
                # `net/http` falls back to the `http_proxy`/`https_proxy`/`no_proxy` environment variables.
                Net::HTTP.new(url.host, port)
              else
                # `https://` targets are tunnelled through the proxy with CONNECT by `net/http` itself.
                Net::HTTP.new(
                  url.host,
                  port,
                  proxy.hostname,
                  proxy.port,
                  proxy.user&.then { URI.decode_uri_component(_1) },
                  proxy.password&.then { URI.decode_uri_component(_1) }
                )
              end

            # Without TCP keep-alive, a NAT can drop a connection that stays silent until the response is ready.
            # `net/http` has no option for it, but calls this hook after every connect, its own reconnects included.
            conn.define_singleton_method(:on_connect) do
              super()
              socket = @socket.io.to_io
              socket.setsockopt(::Socket::SOL_SOCKET, ::Socket::SO_KEEPALIVE, true)
              # `TCP_KEEPALIVE` is macOS's name for `TCP_KEEPIDLE`.
              {TCP_KEEPIDLE: 60, TCP_KEEPALIVE: 60, TCP_KEEPINTVL: 60, TCP_KEEPCNT: 5}.each do |name, value|
                next unless ::Socket.const_defined?(name)

                socket.setsockopt(::Socket::IPPROTO_TCP, ::Socket.const_get(name), value)
              rescue SocketError, SystemCallError
                # A platform can define an option and still reject it.
              end
            end

            conn.tap do
              _1.use_ssl = %w[https wss].include?(url.scheme)
              _1.max_retries = 0

              (_1.cert_store = cert_store) if _1.use_ssl?
            end
          end

          # @api private
          #
          # @param proxy [String, URI::Generic, nil]
          #
          # @raise [ArgumentError]
          # @return [URI::Generic, nil]
          def parse_proxy(proxy)
            return nil if proxy.nil?

            parsed =
              case proxy
              in URI::Generic
                proxy
              in String
                begin
                  URI(proxy)
                rescue URI::InvalidURIError
                  nil
                end
              else
                nil
              end

            # The offending value is deliberately left out of the message since proxy URLs often embed credentials.
            if parsed.nil? || parsed.scheme&.downcase != "http" || parsed.host.to_s.empty?
              raise ArgumentError.new("Expected proxy to be an http:// URL with a host, for example http://proxy.example.com:8080")
            end

            parsed
          end

          # @api private
          #
          # @param conn [Net::HTTP]
          # @param deadline [Float, nil]
          # @param idle_timeout [Float, nil]
          def calibrate_socket_timeout(conn, deadline, idle_timeout = nil)
            timeout = [deadline&.-(Anthropic::Internal::Util.monotonic_secs), idle_timeout].compact.min
            conn.open_timeout = conn.read_timeout = conn.write_timeout = conn.continue_timeout = timeout
          end

          # @api private
          #
          # @param request [Hash{Symbol=>Object}] .
          #
          #   @option request [Symbol] :method
          #
          #   @option request [URI::Generic] :url
          #
          #   @option request [Hash{String=>String}] :headers
          #
          # @param blk [Proc]
          #
          # @yieldparam [String]
          # @return [Array(Net::HTTPGenericRequest, Proc)]
          def build_request(request, &blk)
            method, url, headers, body = request.fetch_values(:method, :url, :headers, :body)
            req = Net::HTTPGenericRequest.new(
              method.to_s.upcase,
              !body.nil?,
              method != :head,
              URI(url.to_s) # ensure we construct a URI class of the right scheme
            )

            headers.each { req[_1] = _2 }

            case body
            in nil
              req["content-length"] ||= 0 unless req["transfer-encoding"]
            in String
              req["content-length"] ||= body.bytesize.to_s unless req["transfer-encoding"]
              req.body_stream = Anthropic::Internal::Util::ReadIOAdapter.new(body, &blk)
            in StringIO
              req["content-length"] ||= body.size.to_s unless req["transfer-encoding"]
              req.body_stream = Anthropic::Internal::Util::ReadIOAdapter.new(body, &blk)
            in Pathname | IO | Enumerator
              req["transfer-encoding"] ||= "chunked" unless req["content-length"]
              req.body_stream = Anthropic::Internal::Util::ReadIOAdapter.new(body, &blk)
            end

            [req, req.body_stream&.method(:close)]
          end
        end

        # @api private
        #
        # @param url [URI::Generic]
        # @param deadline [Float]
        # @param blk [Proc]
        #
        # @raise [Timeout::Error]
        # @yieldparam [Net::HTTP]
        private def with_pool(url, deadline:, &blk)
          origin = Anthropic::Internal::Util.uri_origin(url)
          timeout = deadline - Anthropic::Internal::Util.monotonic_secs
          pool =
            @mutex.synchronize do
              @pools[origin] ||= ConnectionPool.new(size: @size) do
                self.class.connect(cert_store: @cert_store, url: url, proxy: @proxy)
              end
            end

          pool.with(timeout: timeout, &blk)
        end

        # @api private
        #
        # @param request [Hash{Symbol=>Object}] .
        #
        #   @option request [Symbol] :method
        #
        #   @option request [URI::Generic] :url
        #
        #   @option request [Hash{String=>String}] :headers
        #
        #   @option request [Object] :body
        #
        #   @option request [Float] :deadline
        #
        #   @option request [Float] :timeout
        #
        #   @option request [Hash{Symbol=>Object}, nil] :stream
        #
        # @return [Array(Integer, Net::HTTPResponse, Enumerable<String>)]
        def execute(request)
          url, deadline, timeout = request.fetch_values(:url, :deadline, :timeout)
          host = "#{url.host}#{":#{url.port}" unless url.port == url.default_port}"

          req = nil
          idle_timeout = nil
          finished = false
          context = OpenTelemetry::Context.current

          # rubocop:disable Metrics/BlockLength
          enum = Enumerator.new do |y|
            next if finished

            # This enumerator's fiber has a context of its own, so it takes the caller's: HTTP
            # instrumentation then starts its spans as children of the span of the API call.
            token = OpenTelemetry::Context.attach(context)
            with_pool(url, deadline: deadline) do |conn|
              eof = false
              closing = nil
              ::Thread.handle_interrupt(Object => :never) do
                ::Thread.handle_interrupt(Object => :immediate) do
                  req, closing = self.class.build_request(request) do
                    self.class.calibrate_socket_timeout(conn, deadline)
                  end

                  self.class.calibrate_socket_timeout(conn, deadline)
                  unless conn.started?
                    conn.keep_alive_timeout = self.class::KEEP_ALIVE_TIMEOUT
                    conn.start
                  end

                  self.class.calibrate_socket_timeout(conn, deadline)
                  ::Kernel.catch(:jump) do
                    conn.request(req) do |rsp|
                      y << [req, rsp]
                      ::Kernel.throw(:jump) if finished

                      # A body shorter than its content-length is a dropped connection, not a whole body.
                      rsp.ignore_eof = false if rsp.is_a?(Net::HTTPSuccess)
                      if rsp.is_a?(Net::HTTPSuccess) && (stream = request[:stream])
                        timeout_set, idle_timeout = stream.fetch_values(:timeout_set, :idle_timeout)
                        deadline = nil unless timeout_set
                        self.class.calibrate_socket_timeout(conn, deadline, idle_timeout)
                      end
                      rsp.read_body do |bytes|
                        y << bytes.force_encoding(Encoding::BINARY)
                        ::Kernel.throw(:jump) if finished

                        self.class.calibrate_socket_timeout(conn, deadline, idle_timeout)
                      end
                      eof = true
                    end
                  end
                end
              ensure
                begin
                  conn.finish if !eof && conn&.started?
                ensure
                  closing&.call
                end
              end
            end
          rescue Timeout::Error
            idle = idle_timeout && (deadline.nil? || Anthropic::Internal::Util.monotonic_secs < deadline)
            limit = (idle ? idle_timeout : timeout).to_s.delete_suffix(".0")
            message = "Request to #{host} timed out after #{limit}s#{' without receiving data' if idle}"
            raise Anthropic::Errors::APITimeoutError.new(url: url, request: req, message: message)
          rescue StandardError => e
            if req&.body_stream&.failed?
              raise Anthropic::Errors::APIConnectionError.new(url: url, request: req)
            end

            e = e.cause until e.cause.nil?
            reason =
              case e
              when SystemCallError, SocketError, IOError, OpenSSL::SSL::SSLError,
                   Net::ProtocolError, Net::HTTPBadResponse, Net::HTTPHeaderSyntaxError
                e.message
              else
                # Other errors can print their input: NoMatchingPatternError's text is the whole request body.
                e.class
              end
            message = "Connection#{" to #{host}" unless host.empty?} failed: #{reason}"
            raise Anthropic::Errors::APIConnectionError.new(url: url, request: req, message: message)
          ensure
            OpenTelemetry::Context.detach(token) unless token.nil?
          end
          # rubocop:enable Metrics/BlockLength

          # The enumerator runs in a fiber of its own, so an error raised there has none of the caller's frames.
          enum.define_singleton_method(:next) do
            super()
          rescue Anthropic::Errors::APIConnectionError => e
            raise e.class.new(url: url, request: req, message: e.message), cause: e.cause
          end

          _, response = enum.next
          body = Anthropic::Internal::Util.fused_enum(enum, external: true) do
            finished = true
            loop { enum.next }
          end
          [Integer(response.code), response, body]
        end

        # @api private
        #
        # @param size [Integer]
        # @param proxy [String, URI::Generic, nil]
        def initialize(size: self.class::DEFAULT_MAX_CONNECTIONS, proxy: nil)
          @mutex = Mutex.new
          @size = size
          @proxy = self.class.parse_proxy(proxy)
          @cert_store = PooledNetRequester.default_cert_store
          @pools = {}
        end

        # @api private
        #
        # @return [String]
        def inspect
          # Proxy URLs often embed credentials, so never surface the password.
          proxy = @proxy&.then { _1.password.nil? ? _1 : _1.dup.tap { |uri| uri.password = "REDACTED" } }
          "#<#{self.class.name}:0x#{object_id.to_s(16)} size=#{@size} proxy=#{proxy.inspect}>"
        end

        define_sorbet_constant!(:Request) do
          T.type_alias do
            {
              method: Symbol,
              url: URI::Generic,
              headers: T::Hash[String, String],
              body: T.anything,
              deadline: Float,
              timeout: Float,
              stream: T.nilable(T::Hash[Symbol, T.anything])
            }
          end
        end
      end
    end
  end
end
