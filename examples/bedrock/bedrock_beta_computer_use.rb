#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strong

require_relative "../../lib/anthropic"

# gets API credentials from environment variable `AWS_REGION` and `AWS_SECRET_ACCESS_KEY`
anthropic = Anthropic::BedrockClient.new

message = anthropic.beta.messages.create(
  max_tokens: 1024,
  messages: [
    {
      role: "user",
      content: "Save a picture of a cat to my desktop."
    }
  ],
  tools: [
    {type: "computer_toolset_20260801"},
    {
      type: "text_editor_20250728",
      name: "str_replace_based_edit_tool"
    },
    {
      type: "bash_20250124",
      name: "bash"
    }
  ],
  model: "us.anthropic.claude-sonnet-5-6"
)

pp(message.content)
