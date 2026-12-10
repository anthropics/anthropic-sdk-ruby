# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # An answer to an MCP server's request.
          module BetaManagedAgentsBedrockMCPElicitationResponse
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Send this in any of three cases: your application has completed the consent (see the parameters of `user.mcp_elicitation_response`), the person has already given the same consent at a different link, or the person needs a new link. The service then makes the tool call again with the same input, and writes no second `agent.mcp_tool_use` event. If the tool is by then removed or disabled, or the `mcp_servers` entry of that name has changed, the service does not make the call, and the tool call ends with an error result. If the first call already changed something, that change can happen twice. `accept` does not show that the consent succeeded: only the MCP server knows that, and it can ask again with a new `agent.mcp_elicitation`.
            variant :accept,
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept }

            # The person said no. The tool call ends with an error result.
            variant :decline,
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline }

            # The person left without choosing. The tool call ends with an error result.
            variant :cancel,
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel }

            module Type
              extend Anthropic::Internal::Type::Enum

              ACCEPT = :accept
              DECLINE = :decline
              CANCEL = :cancel

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel]
            def self.new(type:, **args)
              case type.to_sym
              when :accept
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept.new(**args)
              when :decline
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline.new(**args)
              when :cancel
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
