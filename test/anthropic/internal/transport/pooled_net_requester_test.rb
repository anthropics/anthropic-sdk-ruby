# frozen_string_literal: true

require "socket"

require_relative "../../test_helper"

class Anthropic::Test::PooledNetRequesterTest < Minitest::Test
  Internal = Anthropic::Internal

  # Tests run in parallel and another test may have WebMock enabled, so connect with the real client.
  class Requester < Anthropic::Internal::Transport::PooledNetRequester
    def self.connect(url:, **)
      adapter = "WebMock::HttpLibAdapters::NetHttpAdapter::OriginalNetHTTP"
      http = Object.const_defined?(adapter) ? Object.const_get(adapter) : Net::HTTP
      http.new(url.host, url.port)
    end
  end

  # Answers one request with `response`, then closes the connection.
  def serve(response)
    server = TCPServer.new("127.0.0.1", 0)
    thread =
      Thread.new do
        socket = server.accept
        socket.readpartial(4096)
        socket.write(response)
        socket.close
      end
    yield(URI("http://127.0.0.1:#{server.addr[1]}/"))
  ensure
    thread&.join
    server&.close
  end

  def execute(url)
    timeout = 5.0
    deadline = Anthropic::Internal::Util.monotonic_secs + timeout
    Requester.new.execute(
      {
        method: :get,
        url: url,
        headers: {},
        body: nil,
        deadline: deadline,
        timeout: timeout
      }
    )
  end

  def test_body_shorter_than_content_length
    serve("HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ncontent-length: 10\r\n\r\n{\"a\"") do |url|
      status, _, body = execute(url)

      assert_equal(200, status)
      assert_raises(Anthropic::Errors::APIConnectionError) { body.to_a }
    end
  end

  def test_redirect_or_error_body_shorter_than_content_length
    [302, 400, 429, 500].each do |code|
      serve("HTTP/1.1 #{code} Status\r\ncontent-type: application/json\r\ncontent-length: 10\r\n\r\n{\"a\"") do |url|
        status, _, body = execute(url)

        assert_equal(code, status)
        assert_equal("{\"a\"", body.to_a.join)
      end
    end
  end

  def test_new_socket_has_tcp_keep_alive
    server = TCPServer.new("127.0.0.1", 0)
    url = URI("http://127.0.0.1:#{server.addr[1]}/")
    http = Internal::Transport::PooledNetRequester.connect(cert_store: nil, url: url)
    idle = RUBY_PLATFORM.include?("darwin") ? :KEEPALIVE : :KEEPIDLE

    # `net/http` connects and reconnects through this method. WebMock replaces `start`, but not this.
    http.send(:connect)
    socket = http.instance_variable_get(:@socket).io

    assert(socket.getsockopt(:SOCKET, :KEEPALIVE).bool)
    assert_equal(60, socket.getsockopt(:TCP, idle).int)
    assert_equal(60, socket.getsockopt(:TCP, :KEEPINTVL).int)
    assert_equal(5, socket.getsockopt(:TCP, :KEEPCNT).int)
  ensure
    socket&.close
    server&.close
  end

  def test_whole_body
    serve("HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ncontent-length: 7\r\n\r\n{\"a\":1}") do |url|
      status, _, body = execute(url)

      assert_equal(200, status)
      assert_equal("{\"a\":1}", body.to_a.join)
    end
  end
end
