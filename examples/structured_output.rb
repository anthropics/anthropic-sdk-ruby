#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "../lib/anthropic"

anthropic = Anthropic::Client.new

class FamousNumber < Anthropic::BaseModel
  required :value, Float
  optional :reason, String, doc: "why is this number mathematically significant?"
end

class Output < Anthropic::BaseModel
  doc "some famous numbers"

  required :numbers, Anthropic::ArrayOf[FamousNumber], min_length: 3, max_length: 5
end

message = anthropic.messages.create(
  model: "claude-sonnet-5-6",
  max_tokens: 9999,
  messages: [
    {
      role: "user",
      content: "give me some famous numbers"
    }
  ],
  output_config: {format: Output}
)

begin
  puts("\n---- retrieving parsed structured json response via a short hand method: `#parsed_output` ----\n")

  pp(message.parsed_output)
end

begin
  puts("\n---- parsed structured json response without the short hand ----\n")

  parsed = message.content.grep(Anthropic::Models::TextBlock).last&.parsed

  pp(parsed)
end
