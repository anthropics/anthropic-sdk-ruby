#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strong

require_relative "../../lib/anthropic"

# gets the region from environment variable `AWS_REGION` and API credentials from `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`
anthropic = Anthropic::BedrockClient.new

# Amazon Bedrock refuses a create-agent request that names no role.
agent = anthropic.beta.agents.create(
  model: "global.anthropic.claude-sonnet-5-5",
  name: "example-agent",
  execution_identity: {type: :aws_role, role_arn: "arn:aws:iam::111122223333:role/ExampleAgentRole"}
)

session = anthropic.beta.sessions.create(
  agent: agent.id,
  environment_id: "arn:aws:bedrock-agentcore:us-east-1:111122223333:runtime/example-sandbox-a1b2c3d4e5",
  role_arn: "arn:aws:iam::111122223333:role/ExampleRole"
)

stream = anthropic.beta.sessions.events.stream_events(session.id)

anthropic.beta.sessions.events.send_(
  session.id,
  events: [{type: "user.message", content: [{type: "text", text: "Write a short haiku about the ocean."}]}]
)

stream.each do |event|
  case event
  when Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent
    texts = event.content.grep(Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock)
    texts.each { puts(_1.text) }
  when Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent
    break
  end
end
