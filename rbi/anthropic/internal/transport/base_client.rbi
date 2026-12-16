# typed: strong

module Anthropic
  module Internal
    module Transport
      # @api private
      class BaseClient
        extend Anthropic::Internal::Util::SorbetRuntimeSupport

        abstract!

        RequestComponents =
          T.type_alias do
            {
              method: Symbol,
              path: T.any(String, T::Array[String]),
              query:
                T.nilable(
                  T::Hash[String, T.nilable(T.any(T::Array[String], String))]
                ),
              headers:
                T.nilable(
                  T::Hash[
                    String,
                    T.nilable(
                      T.any(
                        String,
                        Integer,
                        T::Array[T.nilable(T.any(String, Integer))]
                      )
                    )
                  ]
                ),
              body: T.nilable(T.anything),
              unwrap:
                T.nilable(
                  T.any(
                    Symbol,
                    Integer,
                    T::Array[T.any(Symbol, Integer)],
                    T.proc.params(arg0: T.anything).returns(T.anything)
                  )
                ),
              page:
                T.nilable(
                  T::Class[Internal::Type::BasePage[Internal::Type::BaseModel]]
                ),
              stream:
                T.nilable(
                  T::Class[
                    Internal::Type::BaseStream[
                      T.anything,
                      Internal::Type::BaseModel
                    ]
                  ]
                ),
              model: T.nilable(Internal::Type::Converter::Input),
              qualifiers: T.nilable(T::Hash[Symbol, String]),
              span_name: T.nilable(String),
              span_attributes: T.nilable(T::Hash[String, T.anything]),
              span_created_id:
                T.nilable(T.any(String, T::Hash[String, Symbol])),
              span_route: T.nilable(String),
              span_query: T.nilable(T::Array[String]),
              span_content_query: T.nilable(T::Array[String]),
              options: T.nilable(RequestOptions::OrHash)
            }
          end

        RequestInput =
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
              cast_to: T.nilable(Internal::Type::Converter::Input),
              stream: T.nilable(T::Class[T.anything]),
              unwrap:
                T.nilable(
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
              middleware: T::Array[Middleware::Entry],
              metadata: T::Hash[Symbol, T.anything]
            }
          end

        # from whatwg fetch spec
        MAX_REDIRECTS = 20

        PLATFORM_HEADERS = T::Hash[String, String]

        class << self
          # @api private
          sig { params(req: BaseClient::RequestComponents).void }
          def validate!(req)
          end

          # @api private
          sig do
            params(status: Integer, headers: T::Hash[String, String]).returns(
              T::Boolean
            )
          end
          def should_retry?(status, headers:)
          end

          # @api private
          sig do
            params(
              request: Internal::Transport::BaseClient::RequestInput,
              status: Integer,
              response_headers: T::Hash[String, String],
              span: T.nilable(T.anything)
            ).returns(Internal::Transport::BaseClient::RequestInput)
          end
          def follow_redirect(
            request,
            status:,
            response_headers:,
            # the span of the API call
            span: nil
          )
          end

          # @api private
          sig do
            params(
              status: T.any(Integer, Errors::APIConnectionError),
              stream: T.nilable(T::Enumerable[String])
            ).void
          end
          def reap_connection!(status, stream:)
          end
        end

        sig { returns(URI::Generic) }
        attr_reader :base_url

        sig { returns(Float) }
        attr_reader :timeout

        sig { returns(Integer) }
        attr_reader :max_retries

        sig { returns(Float) }
        attr_reader :initial_retry_delay

        sig { returns(Float) }
        attr_reader :max_retry_delay

        sig { returns(T::Hash[String, String]) }
        attr_reader :headers

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_header

        # @api private
        sig { returns(Internal::Transport::PooledNetRequester) }
        attr_reader :requester

        sig { returns(T::Array[Middleware::Entry]) }
        attr_reader :middleware

        # @api private
        sig do
          params(
            base_url: String,
            proxy: T.nilable(T.any(String, URI::Generic)),
            timeout: Float,
            stream_idle_timeout: T.nilable(Float),
            max_retries: Integer,
            initial_retry_delay: Float,
            max_retry_delay: Float,
            open_telemetry: T.nilable(T.any(T::Boolean, Internal::AnyHash)),
            middleware: T.nilable(Middleware::EntryOrArray),
            headers:
              T::Hash[
                String,
                T.nilable(
                  T.any(
                    String,
                    Integer,
                    T::Array[T.nilable(T.any(String, Integer))]
                  )
                )
              ],
            idempotency_header: T.nilable(String),
            requester:
              T.nilable(Anthropic::Internal::Transport::PooledNetRequester)
          ).returns(T.attached_class)
        end
        def self.new(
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
        end

        # @api private
        sig { overridable.returns(T::Hash[String, String]) }
        private def auth_headers
        end

        # @api private
        #
        # The innermost middleware, inside the client's and the request's. A client for
        # another platform overrides it to adapt and authenticate each attempt. It must
        # not change the request it gets, which later attempts reuse.
        sig { overridable.returns(T.nilable(Middleware::Entry)) }
        private def provider_middleware
        end

        # @api private
        #
        # Whether to retry after a response with this status and these headers.
        sig do
          overridable
            .params(status: Integer, headers: T::Hash[String, String])
            .returns(T::Boolean)
        end
        def retry_request?(status, headers:)
        end

        # @api private
        #
        # Whether `err`, or an error in its `cause` chain, is one that the client retries.
        sig { params(err: Exception).returns(T::Boolean) }
        private def retryable_error?(err)
        end

        # @api private
        #
        # What every span of this client starts with. A client for another platform
        # overrides it.
        sig { overridable.returns(T::Hash[String, String]) }
        def open_telemetry_attributes
        end

        # @api private
        #
        # Whether this client's spans have the `content` attributes.
        sig { overridable.returns(T::Boolean) }
        def open_telemetry_content?
        end

        # @api private
        # The most bytes the `content` attributes of one of this client's spans hold.
        sig { returns(Integer) }
        attr_reader :open_telemetry_max_content_bytes

        # @api private
        #
        # The tracer of this client's spans, or `nil` when they are disabled.
        sig { returns(T.nilable(T.anything)) }
        def open_telemetry_tracer
        end

        # @api private
        #
        # The instrumentation scope of this client's spans. A client for another platform
        # overrides it.
        sig { overridable.returns(String) }
        private def open_telemetry_scope
        end

        # @api private
        sig { returns(String) }
        private def user_agent
        end

        # @api private
        sig { returns(String) }
        private def generate_idempotency_key
        end

        # @api private
        sig do
          overridable
            .params(req: BaseClient::RequestComponents, opts: Internal::AnyHash)
            .returns(Internal::Transport::BaseClient::RequestInput)
        end
        private def build_request(req, opts)
        end

        # @api private
        sig do
          params(
            headers: T::Hash[String, String],
            retry_count: Integer
          ).returns(Float)
        end
        private def retry_delay(headers, retry_count:)
        end

        # @api private
        sig do
          params(
            request: Internal::Transport::BaseClient::RequestInput,
            redirect_count: Integer,
            retry_count: Integer,
            send_retry_header: T::Boolean,
            span: T.nilable(T.anything)
          ).returns(
            [
              Integer,
              T.nilable(Net::HTTPResponse),
              T::Hash[String, String],
              T::Enumerable[String],
              URI::Generic
            ]
          )
        end
        def send_request(
          request,
          redirect_count:,
          retry_count:,
          send_retry_header:,
          # the span of the API call
          span: nil
        )
        end

        # Execute the request specified by `req`. This is the method that all resource
        # methods call into.
        #
        # @overload request(method, path, query: {}, headers: {}, body: nil, unwrap: nil, page: nil, stream: nil, model: Anthropic::Internal::Type::Unknown, qualifiers: nil, span_name: nil, span_attributes: nil, span_created_id: nil, span_route: nil, span_query: nil, span_content_query: nil, options: {})
        sig do
          params(
            method: Symbol,
            path: T.any(String, T::Array[String]),
            query:
              T.nilable(
                T::Hash[String, T.nilable(T.any(T::Array[String], String))]
              ),
            headers:
              T.nilable(
                T::Hash[
                  String,
                  T.nilable(
                    T.any(
                      String,
                      Integer,
                      T::Array[T.nilable(T.any(String, Integer))]
                    )
                  )
                ]
              ),
            body: T.nilable(T.anything),
            unwrap:
              T.nilable(
                T.any(
                  Symbol,
                  Integer,
                  T::Array[T.any(Symbol, Integer)],
                  T.proc.params(arg0: T.anything).returns(T.anything)
                )
              ),
            page:
              T.nilable(
                T::Class[Internal::Type::BasePage[Internal::Type::BaseModel]]
              ),
            stream:
              T.nilable(
                T::Class[
                  Internal::Type::BaseStream[
                    T.anything,
                    Internal::Type::BaseModel
                  ]
                ]
              ),
            model: T.nilable(Internal::Type::Converter::Input),
            qualifiers: T.nilable(T::Hash[Symbol, String]),
            span_name: T.nilable(String),
            span_attributes: T.nilable(T::Hash[String, T.anything]),
            span_created_id: T.nilable(T.any(String, T::Hash[String, Symbol])),
            span_route: T.nilable(String),
            span_query: T.nilable(T::Array[String]),
            span_content_query: T.nilable(T::Array[String]),
            options: T.nilable(RequestOptions::OrHash)
          ).returns(T.anything)
        end
        def request(
          method,
          path,
          query: {},
          headers: {},
          body: nil,
          unwrap: nil,
          page: nil,
          stream: nil,
          model: Internal::Type::Unknown,
          qualifiers: nil,
          span_name: nil,
          span_attributes: nil,
          span_created_id: nil,
          span_route: nil,
          span_query: nil,
          span_content_query: nil,
          options: {}
        )
        end

        # @api private
        #
        # Yields the final response's status and headers before the body is decoded.
        sig do
          params(
            req: BaseClient::RequestComponents,
            span: T.nilable(T.anything),
            blk:
              T.nilable(
                T
                  .proc
                  .params(status: Integer, headers: T::Hash[String, String])
                  .void
              )
          ).returns(T.anything)
        end
        private def execute_request(req, span: nil, &blk)
        end

        # @api private
        sig { returns(String) }
        def inspect
        end
      end

      # @api private
      class RetryControl
        # @api private
        sig { params(req: APIRequest).returns(T.nilable(RetryControl)) }
        def self.of(req)
        end

        # @api private
        sig do
          params(
            req: APIRequest,
            nxt: T.proc.params(req: APIRequest).returns(APIResponse)
          ).returns(APIResponse)
        end
        def send_with_retries(req, nxt)
        end

        # @api private
        sig { void }
        def stop_retries
        end

        # @api private
        sig do
          params(on_send: Middleware::Callable, on_stop: T.proc.void).returns(
            T.attached_class
          )
        end
        def self.new(on_send:, on_stop:)
        end
      end
    end
  end
end
