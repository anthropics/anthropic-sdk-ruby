# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockThreads
            sig do
              returns(
                Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads::BedrockEvents
              )
            end
            attr_reader :events

            # Get Session Thread
            sig do
              params(
                thread_id: String,
                session_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
              )
            end
            def retrieve(
              # Path param: Unique identifier of the thread to retrieve.
              thread_id,
              # Path param: Unique identifier of the session the thread belongs to.
              session_id:,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # List Session Threads
            sig do
              params(
                session_id: String,
                limit: Integer,
                page: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
                ]
              )
            end
            def list(
              # Path param: Session ID to list threads for.
              session_id,
              # Query param: Maximum results per page, from 1 to 1000. The default is not fixed,
              # so send this field if you need a known page size.
              limit: nil,
              # Query param: Opaque pagination cursor from a previous response's `next_page`.
              # Forward-only.
              page: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # Archive Session Thread
            sig do
              params(
                thread_id: String,
                session_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
              )
            end
            def archive(
              # Path param: Unique identifier of the thread to archive.
              thread_id,
              # Path param: Unique identifier of the session the thread belongs to.
              session_id:,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
