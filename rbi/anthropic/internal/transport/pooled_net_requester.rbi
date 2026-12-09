# typed: strong

module Anthropic
  module Internal
    module Transport
      # @api private
      class PooledNetRequester
        extend Anthropic::Internal::Util::SorbetRuntimeSupport

        Request =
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

        # from the golang stdlib
        # https://github.com/golang/go/blob/c8eced8580028328fde7c03cbfcb720ce15b2358/src/net/http/transport.go#L49
        KEEP_ALIVE_TIMEOUT = 30

        DEFAULT_MAX_CONNECTIONS = T.let(T.unsafe(nil), Integer)

        class << self
          # @api private
          #
          # The system CA bundle costs a few milliseconds and about 1 MB to load, so clients share one
          # store, built on first use rather than at load time so that `SSL_CERT_FILE`/`SSL_CERT_DIR` set
          # after `require` still apply.
          sig { returns(OpenSSL::X509::Store) }
          def default_cert_store
          end

          # @api private
          sig do
            params(
              cert_store: OpenSSL::X509::Store,
              url: URI::Generic,
              proxy: T.nilable(URI::Generic)
            ).returns(Net::HTTP)
          end
          def connect(cert_store:, url:, proxy: nil)
          end

          # @api private
          sig do
            params(proxy: T.nilable(T.any(String, URI::Generic))).returns(
              T.nilable(URI::Generic)
            )
          end
          def parse_proxy(proxy)
          end

          # @api private
          sig do
            params(
              conn: Net::HTTP,
              deadline: T.nilable(Float),
              idle_timeout: T.nilable(Float)
            ).void
          end
          def calibrate_socket_timeout(conn, deadline, idle_timeout = nil)
          end

          # @api private
          sig do
            params(
              request:
                Anthropic::Internal::Transport::PooledNetRequester::Request,
              blk: T.proc.params(arg0: String).void
            ).returns([Net::HTTPGenericRequest, T.proc.void])
          end
          def build_request(request, &blk)
          end
        end

        # @api private
        sig do
          params(
            url: URI::Generic,
            deadline: Float,
            blk: T.proc.params(arg0: Net::HTTP).void
          ).void
        end
        private def with_pool(url, deadline:, &blk)
        end

        # @api private
        sig do
          params(
            request: Anthropic::Internal::Transport::PooledNetRequester::Request
          ).returns([Integer, Net::HTTPResponse, T::Enumerable[String]])
        end
        def execute(request)
        end

        # @api private
        sig do
          params(
            size: Integer,
            proxy: T.nilable(T.any(String, URI::Generic))
          ).returns(T.attached_class)
        end
        def self.new(
          size: Anthropic::Internal::Transport::PooledNetRequester::DEFAULT_MAX_CONNECTIONS,
          proxy: nil
        )
        end

        # @api private
        sig { returns(String) }
        def inspect
        end
      end
    end
  end
end
