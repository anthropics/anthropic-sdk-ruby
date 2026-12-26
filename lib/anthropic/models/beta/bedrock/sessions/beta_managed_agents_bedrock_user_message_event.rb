# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMessageEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute content
            #   Array of content blocks comprising the user message.
            #
            #   @return [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>]
            required :content,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content
                       ]
                     }

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"user.message"]
            required :type, const: :"user.message"

            # @!attribute processed_at
            #   Timestamp when the agent finished processing this message. Omitted while the
            #   event is queued.
            #
            #   @return [Time, nil]
            optional :processed_at, Time

            # @!method initialize(id:, content:, sent_by:, processed_at: nil, type: :"user.message")
            #   A user message event in the session conversation.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param content [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>] Array of content blocks comprising the user message.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param processed_at [Time] Timestamp when the agent finished processing this message.
            #
            #   @param type [Symbol, :"user.message"]

            # Content block in a user message. Can be `text`, `image`, or `document`.
            module Content
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # Regular text content.
              variant :text, -> { Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock }

              # Image content specified directly as base64 data or as a reference via a URL.
              variant :image, -> { Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock }

              # Document content, either specified directly as base64 data, as text, or as a reference via a URL.
              variant :document, -> { Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock }

              # Placeholder for content withheld by Anthropic model policy.
              variant :redacted, -> { Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock }

              module Type
                extend Anthropic::Internal::Type::Enum

                TEXT = :text
                IMAGE = :image
                DOCUMENT = :document
                REDACTED = :redacted

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String] :text The text content.
              #
              #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64ImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsURLImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsURLDocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileDocumentSource] :source The source of the image data.
              #
              #   @option args [String, nil] :context Additional context about the document for the model.
              #
              #   @option args [String, nil] :title The title of the document.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock]
              def self.new(type:, **args)
                case type.to_sym
                when :text
                  Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock.new(**args)
                when :image
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock.new(**args)
                when :document
                  Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock.new(**args)
                when :redacted
                  Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock.new(**args)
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
end
