# frozen_string_literal: true

require "socket"

require_relative "../test_helper"
require_relative "support/platform_client_env"
require "aws-sdk-core"
require "googleauth"

# The options that the cloud clients have in common with {Anthropic::Client}.
class Anthropic::Test::SharedOptionsTest < Minitest::Test
  extend Minitest::Serial
  include Anthropic::Test::PlatformClientEnv

  PLATFORM_ENV_KEYS = %w[ANTHROPIC_FOUNDRY_RESOURCE].freeze

  CLIENTS = {
    Anthropic::AWSClient => {api_key: "key", workspace_id: "ws"},
    Anthropic::BedrockClient => {aws_region: "us-east-1", api_key: "key"},
    Anthropic::BedrockMantleClient => {api_key: "key"},
    Anthropic::FoundryClient => {api_key: "key"},
    Anthropic::GoogleCloudClient => {token_provider: -> { "token" }},
    Anthropic::VertexClient => {region: "us-east5", project_id: "proj"}
  }.freeze

  def setup
    super
    @proxy = TCPServer.new("127.0.0.1", 0)
    @request_lines = []
    @thread = Thread.new { open_silent_stream(@proxy.accept) }
  end

  def teardown
    @thread.kill
    @proxy.close
    super
  end

  def open_silent_stream(socket)
    @request_lines << socket.gets
    socket.write("HTTP/1.1 200 OK\r\ncontent-type: text/event-stream\r\ntransfer-encoding: chunked\r\n\r\n")
    # Without an idle timeout, the stream ends after 5 seconds with another error.
    loop { break unless socket.wait_readable(5) && socket.read_nonblock(65_536, exception: false) }
    socket.close
  end

  CLIENTS.each do |client_class, options|
    define_method(:"test_#{client_class.name}") do
      client = client_class.new(
        **options,
        base_url: "http://api.example.com",
        proxy: "http://127.0.0.1:#{@proxy.addr[1]}",
        stream_idle_timeout: 0.1,
        webhook_key: "whsec"
      )
      stream = client.messages.stream_raw(
        max_tokens: 1,
        messages: [{content: "hi", role: :user}],
        model: :m,
        # With this header, the Vertex client asks Google for no token.
        request_options: {extra_headers: {"authorization" => "Bearer token"}}
      )

      assert_raises(Anthropic::Errors::APITimeoutError) { stream.to_a }
      assert_match(%r{\APOST http://api\.example\.com/}, @request_lines.first)
      assert_equal("whsec", client.webhook_key)
    end
  end
end
