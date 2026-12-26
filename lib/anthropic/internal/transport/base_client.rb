# frozen_string_literal: true

module Anthropic
  module Internal
    module Transport
      # @api private
      #
      # @abstract
      class BaseClient
        extend Anthropic::Internal::Util::SorbetRuntimeSupport

        # from whatwg fetch spec
        MAX_REDIRECTS = 20

        # rubocop:disable Style/MutableConstant
        PLATFORM_HEADERS =
          {
            "x-stainless-arch" => Anthropic::Internal::Util.arch,
            "x-stainless-lang" => "ruby",
            "x-stainless-os" => Anthropic::Internal::Util.os,
            "x-stainless-package-version" => Anthropic::VERSION,
            "x-stainless-runtime" => ::RUBY_ENGINE,
            "x-stainless-runtime-version" => ::RUBY_ENGINE_VERSION
          }
        # rubocop:enable Style/MutableConstant

        class << self
          # @api private
          #
          # @param req [Hash{Symbol=>Object}]
          #
          # @raise [ArgumentError]
          def validate!(req)
            keys = [
              :method,
              :path,
              :query,
              :headers,
              :body,
              :unwrap,
              :page,
              :stream,
              :model,
              :qualifiers,
              :span_name,
              :span_attributes,
              :span_created_id,
              :span_route,
              :span_query,
              :span_content_query,
              :options
            ]
            case req
            in Hash
              req.each_key do |k|
                unless keys.include?(k)
                  raise ArgumentError.new("Request `req` keys must be one of #{keys}, got #{k.inspect}")
                end
              end
            else
              raise ArgumentError.new("Request `req` must be a Hash or RequestOptions, got #{req.inspect}")
            end
          end

          # @api private
          #
          # @param status [Integer]
          # @param headers [Hash{String=>String}]
          #
          # @return [Boolean]
          def should_retry?(status, headers:)
            coerced = Anthropic::Internal::Util.coerce_boolean(headers["x-should-retry"])
            case [coerced, status]
            in [true | false, _]
              coerced
            in [_, 408 | 409 | 429 | (500..)]
              # retry on:
              # 408: timeouts
              # 409: locks
              # 429: rate limits
              # 500+: unknown errors
              true
            else
              false
            end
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
          #   @option request [Integer] :max_retries
          #
          #   @option request [Float] :timeout
          #
          #   @option request [Hash{Symbol=>String}, nil] :qualifiers
          #
          #   @option request [Array<String>] :user_header_keys
          #
          #   @option request [Anthropic::Internal::Type::Converter, Class, nil] :cast_to
          #
          #   @option request [Class, nil] :stream
          #
          #   @option request [Symbol, Integer, Array<Symbol, Integer>, Proc, nil] :unwrap
          #
          #   @option request [Array<String>, nil] :span_query
          #
          #   @option request [Array<String>, nil] :span_content_query
          #
          #   @option request [Hash{Symbol=>Object}] :options
          #
          #   @option request [Array<#call>] :middleware
          #
          #   @option request [Hash{Symbol=>Object}] :metadata
          #
          # @param status [Integer]
          #
          # @param response_headers [Hash{String=>String}]
          #
          # @param span [OpenTelemetry::Trace::Span, nil] the span of the API call
          #
          # @return [Hash{Symbol=>Object}]
          def follow_redirect(request, status:, response_headers:, span: nil)
            method, url, headers = request.fetch_values(:method, :url, :headers)
            location =
              Kernel.then do
                URI.join(url, response_headers["location"])
              rescue ArgumentError
                message = "Server responded with status #{status} but no valid location header."
                raise Anthropic::Errors::APIConnectionError.new(
                  url: url,
                  response: response_headers,
                  message: message
                )
              end

            request = {**request, url: location}

            case [url.scheme, location.scheme]
            in ["https", "http"]
              message = "Tried to redirect to an insecure URL"
              raise Anthropic::Errors::APIConnectionError.new(
                url: url,
                response: response_headers,
                message: message
              )
            else
              nil
            end

            # from whatwg fetch spec
            case [status, method]
            in [301 | 302, :post] | [303, _]
              drop = %w[content-encoding content-language content-length content-location content-type]
              request = {
                **request,
                method: method == :head ? :head : :get,
                headers: headers.except(*drop),
                body: nil
              }
            else
            end

            # from undici
            if Anthropic::Internal::Util.uri_origin(url) != Anthropic::Internal::Util.uri_origin(location)
              # The trace context is for the API's origin only, like the credentials dropped here.
              drop = %w[
                authorization
                cookie
                host
                proxy-authorization
              ] + Anthropic::Internal::Tracing.trace_header_names(span)
              # Without `user_header_keys` no later attempt adds the credentials again.
              # The mark tells a middleware that authenticates not to.
              request = {
                **request.except(:user_header_keys),
                headers: request.fetch(:headers).except(*drop, "x-api-key"),
                metadata: {**request.fetch(:metadata, {}), cross_origin_redirect: true}
              }
            end

            request
          end

          # @api private
          #
          # @param status [Integer, Anthropic::Errors::APIConnectionError]
          # @param stream [Enumerable<String>, nil]
          def reap_connection!(status, stream:)
            case status
            in (..199) | (300..499)
              begin
                stream&.each { next }
              rescue Anthropic::Errors::APIConnectionError
                # Nothing needs the rest of this body, so it does not matter that it was cut off.
              end
            in Anthropic::Errors::APIConnectionError | (500..)
              Anthropic::Internal::Util.close_fused!(stream)
            else
            end
          end
        end

        # @return [URI::Generic]
        attr_reader :base_url

        # @return [Float]
        attr_reader :timeout

        # @return [Integer]
        attr_reader :max_retries

        # @return [Float]
        attr_reader :initial_retry_delay

        # @return [Float]
        attr_reader :max_retry_delay

        # @return [Hash{String=>String}]
        attr_reader :headers

        # @return [String, nil]
        attr_reader :idempotency_header

        # @api private
        # @return [Anthropic::Internal::Transport::PooledNetRequester]
        attr_reader :requester

        # @return [Array<#call>]
        attr_reader :middleware

        # @api private
        #
        # @param base_url [String]
        # @param proxy [String, URI::Generic, nil]
        # @param timeout [Float]
        # @param stream_idle_timeout [Float, nil]
        # @param max_retries [Integer]
        # @param initial_retry_delay [Float]
        # @param max_retry_delay [Float]
        # @param open_telemetry [Hash{Symbol=>Object}, Boolean, nil]
        # @param middleware [Array<#call>, #call, nil]
        # @param headers [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}]
        # @param idempotency_header [String, nil]
        # @param requester [Anthropic::Internal::Transport::PooledNetRequester, nil]
        def initialize(
          base_url:,
          proxy: nil,
          timeout: 0.0,
          stream_idle_timeout: nil,
          max_retries: 0,
          initial_retry_delay: 0.0,
          max_retry_delay: 0.0,
          open_telemetry: nil,
          middleware: nil,
          headers: {},
          idempotency_header: nil,
          requester: nil
        )
          @middleware = Array(middleware).freeze
          @requester = requester || Anthropic::Internal::Transport::PooledNetRequester.new(proxy: proxy)
          @headers = Anthropic::Internal::Util.normalized_headers(
            self.class::PLATFORM_HEADERS,
            {
              "accept" => "application/json",
              "content-type" => "application/json",
              "user-agent" => user_agent
            },
            headers
          )
          @base_url_components = Anthropic::Internal::Util.parse_uri(base_url)
          @base_url = Anthropic::Internal::Util.unparse_uri(@base_url_components)
          @idempotency_header = idempotency_header&.to_s&.downcase
          @timeout = timeout
          @stream_idle_timeout = stream_idle_timeout
          @max_retries = max_retries
          @initial_retry_delay = initial_retry_delay
          @max_retry_delay = max_retry_delay
          open_telemetry = Anthropic::Internal::Tracing.client_option(open_telemetry)
          @tracer = Internal::Tracing.tracer(open_telemetry, open_telemetry_scope)
          @open_telemetry_content = Anthropic::Internal::Tracing.content?(open_telemetry)
          @open_telemetry_max_content_bytes = Anthropic::Internal::Tracing.max_content_bytes(open_telemetry)
          @open_telemetry_propagation = Anthropic::Internal::Tracing.propagation?(open_telemetry)
        end

        # @api private
        #
        # @return [Hash{String=>String}]
        private def auth_headers = {}

        # @api private
        #
        # The innermost middleware, inside the client's and the request's. A client for
        # another platform overrides it to adapt and authenticate each attempt. It must
        # not change the request it gets, which later attempts reuse.
        #
        # @return [#call, nil]
        private def provider_middleware = nil

        # @api private
        #
        # Whether to retry after a response with this status and these headers.
        #
        # @param status [Integer]
        # @param headers [Hash{String=>String}]
        #
        # @return [Boolean]
        def retry_request?(status, headers:)
          self.class.should_retry?(status, headers: headers)
        end

        # @api private
        #
        # Whether `err`, or an error in its `cause` chain, is one that the client retries.
        #
        # @param err [Exception]
        #
        # @return [Boolean]
        private def retryable_error?(err)
          seen = {}.compare_by_identity
          while err && !seen[err]
            seen[err] = true
            case err
            when Anthropic::Errors::RetryableError, Anthropic::Errors::APIConnectionError
              return true
            end
            err = err.cause
          end
          false
        end

        # @api private
        #
        # What every span of this client starts with. A client for another platform
        # overrides it.
        #
        # @return [Hash{String=>String}]
        def open_telemetry_attributes = Anthropic::Internal::Tracing::CLIENT_ATTRIBUTES

        # @api private
        #
        # Whether this client's spans have the `content` attributes.
        #
        # @return [Boolean]
        def open_telemetry_content? = @open_telemetry_content

        # @api private
        # The most bytes the `content` attributes of one of this client's spans hold.
        # @return [Integer]
        attr_reader :open_telemetry_max_content_bytes

        # @api private
        #
        # The tracer of this client's spans, or `nil` when they are disabled.
        #
        # @return [OpenTelemetry::Trace::Tracer, nil]
        def open_telemetry_tracer = @tracer

        # @api private
        #
        # The instrumentation scope of this client's spans. A client for another platform
        # overrides it.
        #
        # @return [String]
        private def open_telemetry_scope = Anthropic::Internal::Tracing::INSTRUMENTATION_SCOPE

        # @api private
        #
        # @return [String]
        private def user_agent = "#{self.class.name}/Ruby #{Anthropic::VERSION}"

        # @api private
        #
        # @return [String]
        private def generate_idempotency_key = "stainless-ruby-retry-#{SecureRandom.uuid}"

        # @api private
        #
        # @param req [Hash{Symbol=>Object}] .
        #
        #   @option req [Symbol] :method
        #
        #   @option req [String, Array<String>] :path
        #
        #   @option req [Hash{String=>Array<String>, String, nil}, nil] :query
        #
        #   @option req [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}, nil] :headers
        #
        #   @option req [Object, nil] :body
        #
        #   @option req [Symbol, Integer, Array<Symbol, Integer>, Proc, nil] :unwrap
        #
        #   @option req [Class<Anthropic::Internal::Type::BasePage>, nil] :page
        #
        #   @option req [Class<Anthropic::Internal::Type::BaseStream>, nil] :stream
        #
        #   @option req [Anthropic::Internal::Type::Converter, Class, nil] :model
        #
        #   @option req [Hash{Symbol=>String}, nil] :qualifiers internal: the query pairs that tell the operation apart from the others with its
        #   path in the OpenAPI document
        #
        #   @option req [String, nil] :span_name
        #
        #   @option req [Hash{String=>Object}, nil] :span_attributes
        #
        #   @option req [String, Hash{String=>Symbol}, nil] :span_created_id
        #
        #   @option req [String, nil] :span_route
        #
        #   @option req [Array<String>, nil] :span_query
        #
        #   @option req [Array<String>, nil] :span_content_query query parameters that are content on this endpoint only
        #
        # @param opts [Hash{Symbol=>Object}] .
        #
        #   @option opts [Hash{String=>Array<String>, String, nil}, nil] :extra_query
        #
        #   @option opts [Hash{String=>String, nil}, nil] :extra_headers
        #
        #   @option opts [Object, nil] :extra_body
        #
        #   @option opts [Hash{Symbol=>String}, nil] :open_telemetry
        #
        #   @option opts [Float, nil] :stream_idle_timeout
        #
        #   @option opts [Array<#call>, #call, nil] :middleware
        #
        #   @option opts [Integer, nil] :max_retries
        #
        #   @option opts [Float, nil] :timeout
        #
        # @return [Hash{Symbol=>Object}]
        private def build_request(req, opts)
          method, uninterpolated_path = req.fetch_values(:method, :path)

          path = Anthropic::Internal::Util.interpolate_path(uninterpolated_path)
          # Only a path that starts with a scheme (`https:`) can change host. Other paths, `/x` and `//host/x` included,
          # resolve under the base URL's path: `./` replaces their leading slashes so `/https://x` is not read as a URL.
          path = path.sub(%r{\A/*}, "./") unless path.match?(/\A[a-z][a-z0-9+.-]*:/i)

          query = Internal::Util.deep_merge(req[:query].to_h, opts[:extra_query].to_h)

          user_header_keys = Anthropic::Internal::Util
                             .normalized_headers(req[:headers].to_h, opts[:extra_headers].to_h)
                             .keys

          headers = Anthropic::Internal::Util.normalized_headers(
            @headers,
            auth_headers,
            req[:headers].to_h,
            opts[:extra_headers].to_h
          )

          if @idempotency_header &&
             !headers.key?(@idempotency_header) &&
             (!Net::HTTP::IDEMPOTENT_METHODS_.include?(method.to_s.upcase) || opts.key?(:idempotency_key))
            headers[@idempotency_header] = opts.fetch(:idempotency_key) { generate_idempotency_key }
          end

          unless headers.key?("x-stainless-retry-count")
            headers["x-stainless-retry-count"] = "0"
          end

          timeout = opts.fetch(:timeout, @timeout).to_f.clamp(0..)
          unless headers.key?("x-stainless-timeout") || timeout.zero?
            headers["x-stainless-timeout"] = timeout.to_s
          end

          headers.reject! { |_, v| v.to_s.empty? }

          body =
            case method
            in :get | :head | :options | :trace
              nil
            else
              Internal::Util.deep_merge(*[req[:body], opts[:extra_body]].compact)
            end

          headers.delete("content-type") if body.nil?

          url = Anthropic::Internal::Util.join_parsed_uri(
            @base_url_components,
            {**req, path: path, query: query}
          )

          {
            method: method,
            url: url,
            headers: headers,
            body: body,
            max_retries: opts.fetch(:max_retries, @max_retries),
            timeout: timeout,
            qualifiers: req[:qualifiers],
            user_header_keys: user_header_keys,
            # The `model` of a paginated request is the type of the page's items, not of the response.
            cast_to: req[:page] ? nil : req.fetch(:model, Anthropic::Internal::Type::Unknown),
            stream: req[:stream],
            unwrap: req[:unwrap],
            span_query: req[:span_query],
            span_content_query: req[:span_content_query],
            options: opts.except(:middleware),
            middleware: Array(opts[:middleware]),
            metadata: {qualifiers: req[:qualifiers]}.compact
          }
        end

        # @api private
        #
        # @param headers [Hash{String=>String}]
        # @param retry_count [Integer]
        #
        # @return [Float]
        private def retry_delay(headers, retry_count:)
          # Non-standard extension
          span = Float(headers["retry-after-ms"], exception: false)&.then { _1 / 1000 }

          retry_header = headers["retry-after"]
          span ||= Float(retry_header, exception: false)
          span ||= retry_header&.then do
            Time.httpdate(_1) - Time.now
          rescue ArgumentError
            nil
          end

          # If the API asks us to wait a certain amount of time, do what it says, however long.
          # A non-positive value, e.g. an HTTP-date in the past, falls back to the computed backoff rather than reaching `sleep`.
          return span if span&.positive?

          # Exponential backoff capped at `max_retry_delay`, minus up to 25% jitter.
          scale = 2**retry_count
          jitter = 1 - (0.25 * rand)
          (@initial_retry_delay * scale).clamp(0, @max_retry_delay) * jitter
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
        #   @option request [Integer] :max_retries
        #
        #   @option request [Float] :timeout
        #
        #   @option request [Hash{Symbol=>String}, nil] :qualifiers
        #
        #   @option request [Array<String>] :user_header_keys
        #
        #   @option request [Anthropic::Internal::Type::Converter, Class, nil] :cast_to
        #
        #   @option request [Class, nil] :stream
        #
        #   @option request [Symbol, Integer, Array<Symbol, Integer>, Proc, nil] :unwrap
        #
        #   @option request [Array<String>, nil] :span_query
        #
        #   @option request [Array<String>, nil] :span_content_query
        #
        #   @option request [Hash{Symbol=>Object}] :options
        #
        #   @option request [Array<#call>] :middleware
        #
        #   @option request [Hash{Symbol=>Object}] :metadata
        #
        # @param redirect_count [Integer]
        #
        # @param retry_count [Integer]
        #
        # @param send_retry_header [Boolean]
        #
        # @param span [OpenTelemetry::Trace::Span, nil] the span of the API call
        #
        # @raise [Anthropic::Errors::APIError]
        # @return [Array(Integer, Net::HTTPResponse, Hash{String=>String}, Enumerable<String>, URI::Generic)]
        def send_request(request, redirect_count:, retry_count:, send_retry_header:, span: nil)
          if send_retry_header
            request.fetch(:headers)["x-stainless-retry-count"] = retry_count.to_s
          end

          url, max_retries, timeout = request.fetch_values(:url, :max_retries, :timeout)
          request_middleware = request.fetch(:middleware, [])
          options = request.fetch(:options, {})
          stream_limits = request[:stream] && {
            # A default timeout only limits the wait for a stream to open.
            timeout_set: options.key?(:timeout) || timeout_overridden?,
            idle_timeout: options.fetch(:stream_idle_timeout, @stream_idle_timeout)
          }

          # `request` is reused by later attempts, so user middleware gets frozen copies of its members. Only
          # `headers` change between attempts, so the other copies are kept. `metadata` is shared on purpose.
          user_middleware_empty = @middleware.empty? && request_middleware.empty?
          freeze = user_middleware_empty ? ->(o) { o } : Anthropic::Internal::Util.method(:deep_frozen_copy)
          api_req = Anthropic::APIRequest.new(
            method: request.fetch(:method),
            url: (request[:frozen_url] ||= freeze.call(url)),
            headers: freeze.call(request.fetch(:headers)),
            body: (request[:frozen_body] ||= freeze.call(request[:body])),
            stream: request[:stream],
            cast_to: request[:cast_to],
            unwrap: request[:unwrap],
            options: (
              request[:frozen_options] ||= freeze.call(request.fetch(:options, {}).merge(timeout: timeout))
            ),
            retry_count: retry_count,
            metadata: request.fetch(:metadata, {})
          )

          # What the innermost middleware sent, which errors and redirects go by.
          adapted_url = url
          adapted_body = request[:body]
          attempt_bodies = []
          attempt_headers = nil
          terminal = lambda do |r|
            attempt_headers = nil
            adapted_url = r.url
            adapted_body = r.body
            Internal::Tracing.record_send(span, self, request, r.url) if span
            # A body that is sent again keeps its encoding: a new one would send an IO that was read as an empty file.
            sent = [r.headers["content-type"], r.body]
            unless request[:encoded]&.first == sent
              request[:encoded] =
                [freeze.call(sent), *Internal::Util.encode_content(r.headers, r.body)]
            end
            _, enc_headers, encoded = request[:encoded]
            input = {
              method: r.method,
              url: r.url,
              headers: r.headers.merge(enc_headers.slice("content-type")),
              body: encoded,
              deadline: Anthropic::Internal::Util.monotonic_secs + timeout,
              timeout: timeout,
              stream: stream_limits
            }
            http_status, raw, body = @requester.execute(input)
            attempt_bodies << body
            res = APIResponse.wrap(http_status, raw, body, request: r)
            attempt_headers = res.headers
            res
          end

          unless request[:chain]
            on_send = lambda do |req, nxt|
              auth = Anthropic::Internal::Util.normalized_headers(auth_headers)
              unchanged = (request.fetch(:headers).to_a & req.headers.to_a).map(&:first) - request[:user_header_keys].to_a
              credentials = auth.slice(*unchanged)
              status, response, headers, stream, = send_request(
                {
                  **request.except(:frozen_url, :frozen_body),
                  method: req.method,
                  url: req.url,
                  headers: {**req.headers, **credentials},
                  body: req.body,
                  metadata: req.metadata,
                  user_header_keys: (auth.keys - credentials.keys if credentials.any?),
                  chain: nxt,
                  last_headers: -> { attempt_headers }
                },
                redirect_count: self.class::MAX_REDIRECTS,
                retry_count: 0,
                send_retry_header: send_retry_header
              )
              APIResponse.new(status:, headers:, body: stream, raw: response, request: req)
            end
            api_req.metadata[:_retry_control] = RetryControl.new(on_send:, on_stop: -> { max_retries = 0 })
          end

          begin
            chain = request[:chain] || Anthropic::Middleware.build_chain(
              [*@middleware, *request_middleware, *provider_middleware],
              terminal
            )
            mres = chain.call(api_req)
            unless mres.is_a?(Anthropic::APIResponse)
              raise TypeError,
                    "middleware returned #{mres.class}, expected Anthropic::APIResponse"
            end
            status, response, headers, returned = mres.to_tuple
            # A middleware can drop a response that it got, whose unread body would hold its connection for good.
            stream = Anthropic::Internal::Util.fused_enum(returned) do
              [returned, *attempt_bodies].each { Anthropic::Internal::Util.close_fused!(_1) }
            end
            # Only a stream is read later. Any other body is read here, so that a connection dropped midway is retried.
            stream = stream.to_a if request[:stream].nil? && status < 300
          rescue StandardError => e
            attempt_bodies.each { Anthropic::Internal::Util.close_fused!(_1) }
            raise unless retryable_error?(e)
            status = e
            # The headers of that response, so that the retry waits as long as the server asked.
            headers = attempt_headers || request[:last_headers]&.call || {}
          end

          case status
          in ..299
            [status, response, headers, stream, adapted_url]
          in 300..399 if redirect_count >= self.class::MAX_REDIRECTS
            self.class.reap_connection!(status, stream: stream)

            message = "Failed to complete the request within #{self.class::MAX_REDIRECTS} redirects."
            raise Anthropic::Errors::APIConnectionError.new(
              url: adapted_url,
              response: response,
              message: message
            )
          in 300..399
            self.class.reap_connection!(status, stream: stream)

            # The last attempt read an IO body to its end.
            adapted_body.rewind if adapted_body.is_a?(StringIO) || adapted_body.is_a?(IO)
            request = self.class.follow_redirect(
              request.merge(url: adapted_url, body: adapted_body),
              status: status,
              response_headers: headers,
              span: (span if @open_telemetry_propagation)
            )
            request.delete(:frozen_body)
            request.delete(:frozen_url)
            send_request(
              request,
              redirect_count: redirect_count + 1,
              retry_count: retry_count,
              send_retry_header: send_retry_header,
              span: span
            )
          in Exception if retry_count >= max_retries ||
            (status.is_a?(Anthropic::Errors::APIConnectionError) && Anthropic::Internal::Util.coerce_boolean(headers["x-should-retry"]) == false)
            raise status
          in (400..) if retry_count >= max_retries || !retry_request?(status, headers: headers)
            decoded = Kernel.then do
              Internal::Util.decode_content(headers, stream: stream, suppress_error: true)
            rescue Anthropic::Errors::APIConnectionError => e
              # The body was cut off, but the status arrived.
              raise if e.is_a?(Anthropic::Errors::APITimeoutError)
            ensure
              self.class.reap_connection!(status, stream: stream)
            end
            decoded = decoded.string if decoded.is_a?(StringIO)

            raise Anthropic::Errors::APIStatusError.for(
              url: adapted_url,
              status: status,
              headers: headers,
              body: decoded,
              request: nil,
              response: response
            )
          in (400..) | Exception
            self.class.reap_connection!(status, stream: stream)

            delay = retry_delay(headers, retry_count: retry_count)
            sleep(delay)

            # The credentials can have changed since the last attempt. A header that the caller set stays. Only a
            # request from `build_request` that no cross-origin redirect has moved has `user_header_keys`.
            if (user_keys = request[:user_header_keys])
              auth_headers.each do |k, v|
                k_norm = k.to_s.downcase
                next if user_keys.include?(k_norm) || v.to_s.empty?
                request.fetch(:headers)[k_norm] = v.to_s.strip
              end
            end

            send_request(
              request,
              redirect_count: redirect_count,
              retry_count: retry_count + 1,
              send_retry_header: send_retry_header,
              span: span
            )
          end
        end

        # Execute the request specified by `req`. This is the method that all resource
        # methods call into.
        #
        # @overload request(method, path, query: {}, headers: {}, body: nil, unwrap: nil, page: nil, stream: nil, model: Anthropic::Internal::Type::Unknown, qualifiers: nil, span_name: nil, span_attributes: nil, span_created_id: nil, span_route: nil, span_query: nil, span_content_query: nil, options: {})
        #
        # @param method [Symbol]
        #
        # @param path [String, Array<String>]
        #
        # @param query [Hash{String=>Array<String>, String, nil}, nil]
        #
        # @param headers [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}, nil]
        #
        # @param body [Object, nil]
        #
        # @param unwrap [Symbol, Integer, Array<Symbol, Integer>, Proc, nil]
        #
        # @param page [Class<Anthropic::Internal::Type::BasePage>, nil]
        #
        # @param stream [Class<Anthropic::Internal::Type::BaseStream>, nil]
        #
        # @param model [Anthropic::Internal::Type::Converter, Class, nil]
        #
        # @param qualifiers [Hash{Symbol=>String}, nil] internal: the query pairs that tell the operation apart from the others with its
        # path in the OpenAPI document
        #
        # @param span_name [String, nil]
        #
        # @param span_attributes [Hash{String=>Object}, nil]
        #
        # @param span_created_id [String, Hash{String=>Symbol}, nil]
        #
        # @param span_route [String, nil]
        #
        # @param span_query [Array<String>, nil]
        #
        # @param span_content_query [Array<String>, nil] query parameters that are content on this endpoint only
        #
        # @param options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil] .
        #
        #   @option options [Hash{String=>Array<String>, String, nil}, nil] :extra_query
        #
        #   @option options [Hash{String=>String, nil}, nil] :extra_headers
        #
        #   @option options [Object, nil] :extra_body
        #
        #   @option options [Hash{Symbol=>String}, nil] :open_telemetry
        #
        #   @option options [Float, nil] :stream_idle_timeout
        #
        #   @option options [Array<#call>, #call, nil] :middleware
        #
        #   @option options [Integer, nil] :max_retries
        #
        #   @option options [Float, nil] :timeout
        #
        # @raise [Anthropic::Errors::APIError]
        # @return [Object]
        def request(req)
          self.class.validate!(req)
          Anthropic::RequestOptions.validate!(req[:options].to_h)
          Anthropic::Internal::Tracing.request_option(req[:options].to_h[:open_telemetry])
          return execute_request(req) if @tracer.nil?

          start_time = Anthropic::Internal::Util.monotonic_secs
          attributes = Internal::Tracing.api_call_span_attributes(self, req)
          span = Anthropic::Internal::Tracing.start_api_call_span(
            @tracer,
            {**req, span_attributes: attributes},
            propagation: @open_telemetry_propagation
          )
          return execute_request(req) if span.nil?

          result = {req: req, client: self, start_time: start_time}
          data = begin
            # The response is kept before its body is decoded: a body that cannot be decoded still has a status.
            result[:data] = OpenTelemetry::Trace.with_span(span) do
              execute_request(req, span: span) { result.update(status: _1, headers: _2) }
            end
          rescue StandardError => e
            result[:error] = e
            raise
          ensure
            unless result[:data].is_a?(Anthropic::Internal::Type::BaseStream)
              Internal::Tracing.end_api_call_span(span, result)
            end
          end
          return data unless data.is_a?(Anthropic::Internal::Type::BaseStream)

          # The stream that the application gets reads `data`, and ends the span once read or closed.
          Internal::Tracing.end_api_call_span_when_stream_ends(span, data, result)
        end

        # @api private
        #
        # Yields the final response's status and headers before the body is decoded.
        #
        # @param req [Hash{Symbol=>Object}]
        # @param span [OpenTelemetry::Trace::Span, nil]
        #
        # @yieldparam status [Integer]
        # @yieldparam headers [Hash{String=>String}]
        #
        # @raise [Anthropic::Errors::APIError]
        # @return [Object]
        private def execute_request(req, span: nil)
          model = req.fetch(:model) { Anthropic::Internal::Type::Unknown }
          opts = req[:options].to_h
          unwrap = req[:unwrap]
          request = build_request(req.except(:options), opts)
          if span && @open_telemetry_propagation
            request.fetch(:headers).update(Anthropic::Internal::Tracing.inject(span))
          end

          # Don't send the current retry count in the headers if the caller modified the header defaults.
          send_retry_header = request.fetch(:headers)["x-stainless-retry-count"] == "0"
          status, response, headers, stream, url = send_request(
            request,
            redirect_count: 0,
            retry_count: 0,
            send_retry_header: send_retry_header,
            span: span
          )
          yield(status, headers) if block_given?

          decoded = Anthropic::Internal::Util.decode_content(
            headers,
            stream: stream,
            binary: model == StringIO
          )
          case req
          in {stream: Class => st}
            st.new(
              model: model,
              url: url,
              status: status,
              headers: headers,
              response: response,
              unwrap: unwrap,
              stream: decoded
            )
          in {page: Class => page}
            page.new(client: self, req: req, headers: headers, page_data: decoded)
          else
            unwrapped = Internal::Util.dig(decoded, unwrap)
            Internal::Type::Converter.coerce(model, unwrapped)
          end
        end

        # @api private
        #
        # @return [String]
        def inspect
          "#<#{self.class.name}:0x#{object_id.to_s(16)} base_url=#{@base_url} max_retries=#{@max_retries} timeout=#{@timeout}>"
        end

        define_sorbet_constant!(:RequestComponents) do
          T.type_alias do
            {
              method: Symbol,
              path: T.any(String, T::Array[String]),
              query: T.nilable(T::Hash[String, T.nilable(T.any(T::Array[String], String))]),
              headers: T.nilable(
                T::Hash[String,
                        T.nilable(
                          T.any(
                            String,
                            Integer,
                            T::Array[T.nilable(T.any(String, Integer))]
                          )
                        )]
              ),
              body: T.nilable(T.anything),
              unwrap: T.nilable(
                T.any(
                  Symbol,
                  Integer,
                  T::Array[T.any(Symbol, Integer)],
                  T.proc.params(arg0: T.anything).returns(T.anything)
                )
              ),
              page: T.nilable(T::Class[Anthropic::Internal::Type::BasePage[Anthropic::Internal::Type::BaseModel]]),
              stream: T.nilable(
                T::Class[Internal::Type::BaseStream[T.anything, Internal::Type::BaseModel]]
              ),
              model: T.nilable(Anthropic::Internal::Type::Converter::Input),
              qualifiers: T.nilable(T::Hash[Symbol, String]),
              span_name: T.nilable(String),
              span_attributes: T.nilable(T::Hash[String, T.anything]),
              span_created_id: T.nilable(T.any(String, T::Hash[String, Symbol])),
              span_route: T.nilable(String),
              span_query: T.nilable(T::Array[String]),
              span_content_query: T.nilable(T::Array[String]),
              options: T.nilable(Anthropic::RequestOptions::OrHash)
            }
          end
        end
        define_sorbet_constant!(:RequestInput) do
          T.type_alias do
            {
              method: Symbol,
              url: URI::Generic,
              headers: T::Hash[String, String],
              body: T.anything,
              max_retries: Integer,
              timeout: Float,
              qualifiers: T.nilable(T::Hash[Symbol, String]),
              user_header_keys: T::Array[String],
              cast_to: T.nilable(Anthropic::Internal::Type::Converter::Input),
              stream: T.nilable(T::Class[T.anything]),
              unwrap: T.nilable(
                T.any(
                  Symbol,
                  Integer,
                  T::Array[T.any(Symbol, Integer)],
                  T.proc.params(arg0: T.anything).returns(T.anything)
                )
              ),
              span_query: T.nilable(T::Array[String]),
              span_content_query: T.nilable(T::Array[String]),
              options: T::Hash[Symbol, T.anything],
              middleware: T::Array[T.anything],
              metadata: T::Hash[Symbol, T.anything]
            }
          end
        end
      end

      # @api private
      class RetryControl
        # @api private
        #
        # @param req [Anthropic::APIRequest]
        #
        # @return [Anthropic::Internal::Transport::RetryControl, nil]
        def self.of(req) = req.metadata[:_retry_control]

        # @api private
        #
        # @param req [Anthropic::APIRequest]
        # @param nxt [#call]
        #
        # @return [Anthropic::APIResponse]
        def send_with_retries(req, nxt)
          stop_retries
          @on_send.call(req, nxt)
        end

        # @api private
        def stop_retries = @on_stop.call

        # @api private
        #
        # @param on_send [Proc]
        # @param on_stop [Proc]
        def initialize(on_send:, on_stop:)
          @on_send = on_send
          @on_stop = on_stop
        end
      end
    end
  end
end
