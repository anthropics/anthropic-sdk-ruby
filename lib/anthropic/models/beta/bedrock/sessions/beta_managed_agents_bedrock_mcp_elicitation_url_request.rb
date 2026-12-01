# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockMCPElicitationURLRequest < Anthropic::Internal::Type::BaseModel
            # @!attribute message
            #   Plain text from the MCP server, at most 10,000 characters. Empty when the MCP
            #   server gave none. The service takes the link out of this text: a word that holds
            #   the link's host reads `[link removed]`, and the whole text reads
            #   `[link removed]` when another word holds a part of the link that can be secret.
            #   Show it as plain text. Do not turn any address in it into a clickable link.
            #
            #   @return [String]
            required :message, String

            # @!attribute type
            #
            #   @return [Symbol, :url]
            required :type, const: :url

            # @!attribute url
            #   The link, an `https` address of at most 8,192 bytes on the host
            #   `bedrock-agentcore.{region}.amazonaws.com`, where `{region}` is the AWS Region
            #   in the gateway's `gateway_arn`, with no port, user name or password. Only the
            #   person who created the session can read it. Every other caller gets null: to get
            #   the link, your application must read this event while signed in as that person.
            #
            #   @return [String, nil]
            required :url, String, nil?: true

            # @!method initialize(message:, url:, type: :url)
            #   A link that the MCP server asks the person to open. The MCP server writes both
            #   the link and the message, and the service checks the form of the link and its
            #   host, not the page that it leads to. Every AWS account shares that host, so the
            #   host does not show who made the link or where it leads. Treat the link and the
            #   message as untrusted content from the MCP server. Show the person the whole link
            #   and which MCP server asks (`mcp_server_name` on the `agent.mcp_elicitation`
            #   event). Do not fetch or open the link until the person chooses to. Open it in a
            #   browser view that neither your application nor a model can read.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest}
            #   for more details.
            #
            #   @param message [String] Plain text from the MCP server, at most 10,000 characters. Empty when the MCP se
            #
            #   @param url [String, nil] The link, an `https` address of at most 8,192 bytes on the host
            #
            #   @param type [Symbol, :url]
          end
        end
      end
    end
  end
end
