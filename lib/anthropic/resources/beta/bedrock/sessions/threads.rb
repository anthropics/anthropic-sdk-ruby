# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockThreads
            # @return [Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads::BedrockEvents]
            attr_reader :events

            # Get Session Thread
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadRetrieveParams} for
            # more details.
            #
            # @overload retrieve(thread_id, session_id:, betas: nil, request_options: {})
            #
            # @param thread_id [String] Path param: Unique identifier of the thread to retrieve.
            #
            # @param session_id [String] Path param: Unique identifier of the session the thread belongs to.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadRetrieveParams
            def retrieve(thread_id, params)
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockThreadRetrieveParams.dump_request(
                  params,
                  :thread_id
                )
              session_id =
                parsed.delete(:session_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_THREADS_RETRIEVE,
                span_attributes: {
                  "anthropic.session.id" => session_id,
                  "anthropic.session.thread.id" => thread_id
                },
                span_route: "/v1/sessions/{session_id}/threads/{thread_id}",
                method: :get,
                path: ["v1/sessions/%1$s/threads/%2$s", session_id, thread_id],
                headers: parsed.transform_keys(betas: "anthropic-beta"),
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # List Session Threads
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadListParams} for more
            # details.
            #
            # @overload list(session_id, limit: nil, page: nil, betas: nil, request_options: {})
            #
            # @param session_id [String] Path param: Session ID to list threads for.
            #
            # @param limit [Integer] Query param: Maximum results per page, from 1 to 1000. The default is not fixed,
            #
            # @param page [String] Query param: Opaque pagination cursor from a previous response's `next_page`. Fo
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread>]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadListParams
            def list(session_id, params = {})
              query_params = [:limit, :page]
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockThreadListParams.dump_request(params, :session_id)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_THREADS_LIST,
                span_attributes: {"anthropic.session.id" => session_id},
                span_route: "/v1/sessions/{session_id}/threads",
                span_query: %w[limit page],
                method: :get,
                path: ["v1/sessions/%1$s/threads", session_id],
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # Archive Session Thread
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadArchiveParams} for
            # more details.
            #
            # @overload archive(thread_id, session_id:, betas: nil, request_options: {})
            #
            # @param thread_id [String] Path param: Unique identifier of the thread to archive.
            #
            # @param session_id [String] Path param: Unique identifier of the session the thread belongs to.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadArchiveParams
            def archive(thread_id, params)
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockThreadArchiveParams.dump_request(
                  params,
                  :thread_id
                )
              session_id =
                parsed.delete(:session_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_THREADS_ARCHIVE,
                span_attributes: {
                  "anthropic.session.id" => session_id,
                  "anthropic.session.thread.id" => thread_id
                },
                span_route: "/v1/sessions/{session_id}/threads/{thread_id}/archive",
                method: :post,
                path: ["v1/sessions/%1$s/threads/%2$s/archive", session_id, thread_id],
                headers: parsed.transform_keys(betas: "anthropic-beta"),
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # @api private
            #
            # @param client [Anthropic::Client]
            def initialize(client:)
              @client = client
              @events =
                Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads::BedrockEvents.new(
                  client: client
                )
            end
          end
        end
      end
    end
  end
end
