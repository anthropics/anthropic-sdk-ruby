# frozen_string_literal: true

require_relative "test_helper"

class Anthropic::Test::ErrorsTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def teardown
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_message
    [
      [
        "message",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":"example_error_code_in_body","retry_after":3},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        "400 Something went wrong. (error_code: example_error_code_in_body, request_id: example_request_id_in_header, path: /foo, type: example_type_in_body)\n\n{\n  \"error_code\": \"example_error_code_in_body\",\n  \"retry_after\": 3\n}"
      ],
      [
        "message alone",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong."}}',
        "400 Something went wrong. (path: /foo)"
      ],
      [
        "message with values only in the body",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":"example_error_code_in_body"},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        "400 Something went wrong. (error_code: example_error_code_in_body, request_id: example_request_id_in_body, path: /foo, type: example_type_in_body)"
      ],
      [
        "message with values only in headers",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"error":{"message":"Something went wrong."}}',
        "400 Something went wrong. (request_id: example_request_id_in_header, path: /foo)"
      ],
      [
        "message with values that are numbers",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":5},"type":5},"request_id":5}',
        "400 Something went wrong. (path: /foo)"
      ],
      [
        "message with empty values",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":""},"type":""},"request_id":""}',
        "400 Something went wrong. (path: /foo)"
      ],
      [
        "message that is a number",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"error":{"message":5,"details":{"error_code":"example_error_code_in_body","retry_after":3},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        '400 {"error":{"message":5,"details":{"error_code":"example_error_code_in_body","retry_after":3},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"} (error_code: example_error_code_in_body, request_id: example_request_id_in_header, path: /foo, type: example_type_in_body)'
      ],
      [
        "empty message",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"error":{"message":"","details":{"error_code":"example_error_code_in_body"},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        '400 {"error":{"message":"","details":{"error_code":"example_error_code_in_body"},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"} (error_code: example_error_code_in_body, request_id: example_request_id_in_header, path: /foo, type: example_type_in_body)'
      ],
      [
        "details with the code last",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"retry_after":3,"error_code":"example_error_code_in_body"},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        "400 Something went wrong. (error_code: example_error_code_in_body, request_id: example_request_id_in_body, path: /foo, type: example_type_in_body)\n\n{\n  \"retry_after\": 3,\n  \"error_code\": \"example_error_code_in_body\"\n}"
      ],
      [
        "details with nested values",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":"example_error_code_in_body","docs":"https://example.com/docs?a=1&b=2","limits":[{"max":3,"strict":true},null]},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        "400 Something went wrong. (error_code: example_error_code_in_body, request_id: example_request_id_in_body, path: /foo, type: example_type_in_body)\n\n{\n  \"error_code\": \"example_error_code_in_body\",\n  \"docs\": \"https://example.com/docs?a=1&b=2\",\n  \"limits\": [\n    {\n      \"max\": 3,\n      \"strict\": true\n    },\n    null\n  ]\n}"
      ],
      [
        "details without the code",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{"retry_after":3}}}',
        "400 Something went wrong. (path: /foo)\n\n{\n  \"retry_after\": 3\n}"
      ],
      [
        "empty details",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":{}}}',
        "400 Something went wrong. (path: /foo)"
      ],
      [
        "details that are null",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":null}}',
        "400 Something went wrong. (path: /foo)"
      ],
      [
        "details that are a string",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":"oops"}}',
        "400 Something went wrong. (path: /foo)\n\n\"oops\""
      ],
      [
        "details that are an array",
        {"content-type" => "application/json"},
        '{"error":{"message":"Something went wrong.","details":[{"@type":"type.googleapis.com/google.rpc.ErrorInfo","reason":"IAM_PERMISSION_DENIED"}]}}',
        "400 Something went wrong. (path: /foo)\n\n[\n  {\n    \"@type\": \"type.googleapis.com/google.rpc.ErrorInfo\",\n    \"reason\": \"IAM_PERMISSION_DENIED\"\n  }\n]"
      ],
      [
        "array of errors",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '[{"error":{"message":"Something went wrong."}}]',
        '400 [{"error":{"message":"Something went wrong."}}] (request_id: example_request_id_in_header, path: /foo)'
      ],
      [
        "top-level message",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"message":"Something went wrong."}',
        '400 {"message":"Something went wrong."} (request_id: example_request_id_in_header, path: /foo)'
      ],
      [
        "capitalized Message",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        '{"Message":"Something went wrong."}',
        '400 {"Message":"Something went wrong."} (request_id: example_request_id_in_header, path: /foo)'
      ],
      [
        "plain text",
        {"content-type" => "text/plain", "request-id" => "example_request_id_in_header"},
        "Something went wrong.",
        "400 Something went wrong. (request_id: example_request_id_in_header, path: /foo)"
      ],
      [
        "JSON null",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        "null",
        "400 status code (no body) (request_id: example_request_id_in_header, path: /foo)"
      ],
      [
        "empty body",
        {"content-type" => "application/json", "request-id" => "example_request_id_in_header"},
        nil,
        "400 status code (no body) (request_id: example_request_id_in_header, path: /foo)"
      ],
      [
        "empty body that is not JSON",
        {"content-type" => "text/plain", "request-id" => "example_request_id_in_header"},
        nil,
        "400 status code (no body) (request_id: example_request_id_in_header, path: /foo)"
      ]
    ].each do |name, headers, body, message|
      stub_request(:get, "http://localhost/foo?bar=baz").to_return(status: 400, headers: headers, body: body)
      client = Anthropic::Client.new(
        base_url: "http://localhost",
        api_key: "my-anthropic-api-key",
        max_retries: 0
      )

      e = assert_raises(Anthropic::Errors::APIStatusError) { client.request(method: :get, path: "foo", query: {bar: "baz"}) }

      assert_equal(message, e.message, name)
    end
  end

  def test_message_of_an_error_event_in_a_stream_has_no_status
    [
      [
        {"content-type" => "text/event-stream", "request-id" => "example_request_id_in_header"},
        '{"error":{"message":"Something went wrong.","details":{"error_code":"example_error_code_in_body","retry_after":3},"type":"example_type_in_body"},"request_id":"example_request_id_in_body"}',
        "Something went wrong. (error_code: example_error_code_in_body, request_id: example_request_id_in_header, path: /foo, type: example_type_in_body)\n\n{\n  \"error_code\": \"example_error_code_in_body\",\n  \"retry_after\": 3\n}"
      ],
      [
        {"content-type" => "text/event-stream", "request-id" => "example_request_id_in_header"},
        "Something went wrong.",
        "Something went wrong. (request_id: example_request_id_in_header, path: /foo)"
      ]
    ].each do |headers, data, message|
      stub_request(:get, "http://localhost/foo?bar=baz").to_return(
        headers: headers,
        body: "event: error\ndata: #{data}\n\n"
      )
      client = Anthropic::Client.new(
        base_url: "http://localhost",
        api_key: "my-anthropic-api-key",
        max_retries: 0
      )
      stream = client.request(method: :get, path: "foo", query: {bar: "baz"}, stream: Anthropic::Internal::Stream)

      e = assert_raises(Anthropic::Errors::APIStatusError) { stream.to_a }

      assert_equal(message, e.message)
    end
  end
end
