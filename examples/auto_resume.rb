#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strong

require_relative "../lib/anthropic"

client = Anthropic::Client.new(
  middleware: [Anthropic::BetaAutoResumeMiddleware.new(max_resumes: 3)],
  timeout: 3600.0
)

stream = client.beta.messages.stream(
  model: "claude-sonnet-5-5",
  max_tokens: 64_000,
  messages: [{role: :user, content: "Write a long story about a lighthouse keeper."}]
)

stream.text.each { print(_1) }
puts("\n\nstopped at #{stream.accumulated_message.stop_reason}")
