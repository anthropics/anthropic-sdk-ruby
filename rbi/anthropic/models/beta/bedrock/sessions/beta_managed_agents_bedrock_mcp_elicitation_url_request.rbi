# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockMCPElicitationURLRequest < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest,
                  Anthropic::Internal::AnyHash
                )
              end

            # Plain text from the MCP server, at most 10,000 characters. Empty when the MCP
            # server gave none. The service takes the link out of this text: a word that holds
            # the link's host reads `[link removed]`, and the whole text reads
            # `[link removed]` when another word holds a part of the link that can be secret.
            # Show it as plain text. Do not turn any address in it into a clickable link.
            sig { returns(String) }
            attr_accessor :message

            sig { returns(Symbol) }
            attr_accessor :type

            # The link, an `https` address of at most 8,192 bytes on the host
            # `bedrock-agentcore.{region}.amazonaws.com`, where `{region}` is the AWS Region
            # in the gateway's `gateway_arn`, with no port, user name or password. Only the
            # person who created the session can read it. Every other caller gets null: to get
            # the link, your application must read this event while signed in as that person.
            sig { returns(T.nilable(String)) }
            attr_accessor :url

            # A link that the MCP server asks the person to open. The MCP server writes both
            # the link and the message, and the service checks the form of the link and its
            # host, not the page that it leads to. Every AWS account shares that host, so the
            # host does not show who made the link or where it leads. Treat the link and the
            # message as untrusted content from the MCP server. Show the person the whole link
            # and which MCP server asks (`mcp_server_name` on the `agent.mcp_elicitation`
            # event). Do not fetch or open the link until the person chooses to. Open it in a
            # browser view that neither your application nor a model can read.
            sig do
              params(
                message: String,
                url: T.nilable(String),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Plain text from the MCP server, at most 10,000 characters. Empty when the MCP
              # server gave none. The service takes the link out of this text: a word that holds
              # the link's host reads `[link removed]`, and the whole text reads
              # `[link removed]` when another word holds a part of the link that can be secret.
              # Show it as plain text. Do not turn any address in it into a clickable link.
              message:,
              # The link, an `https` address of at most 8,192 bytes on the host
              # `bedrock-agentcore.{region}.amazonaws.com`, where `{region}` is the AWS Region
              # in the gateway's `gateway_arn`, with no port, user name or password. Only the
              # person who created the session can read it. Every other caller gets null: to get
              # the link, your application must read this event while signed in as that person.
              url:,
              type: :url
            )
            end

            sig do
              override.returns(
                { message: String, type: Symbol, url: T.nilable(String) }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
