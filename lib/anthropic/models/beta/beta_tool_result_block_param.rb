# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaToolResultBlockParam < Anthropic::Internal::Type::BaseModel
        # @!attribute tool_use_id
        #
        #   @return [String]
        required :tool_use_id, String

        # @!attribute type
        #
        #   @return [Symbol, :tool_result]
        required :type, const: :tool_result

        # @!attribute cache_control
        #   Create a cache control breakpoint at this content block.
        #
        #   @return [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil]
        optional :cache_control, -> { Anthropic::Beta::BetaCacheControlEphemeral }, nil?: true

        # @!attribute content
        #
        #   @return [String, Array<Anthropic::Models::Beta::BetaTextBlockParam, Anthropic::Models::Beta::BetaImageBlockParam, Anthropic::Models::Beta::BetaSearchResultBlockParam, Anthropic::Models::Beta::BetaRequestDocumentBlock, Anthropic::Models::Beta::BetaToolReferenceBlockParam, Anthropic::Models::Beta::BetaBrowserStateBlockParam>, nil]
        optional :content, union: -> { Anthropic::Beta::BetaToolResultBlockParam::Content }

        # @!attribute is_error
        #
        #   @return [Boolean, nil]
        optional :is_error, Anthropic::Internal::Type::Boolean

        # @!attribute status
        #   The state of the tool call after this result. `running` keeps the call open, so
        #   that later `user` messages can send more results for it. `running` works only
        #   for a call to a custom tool that the request defines, and only when the model
        #   made that call directly, not from code execution. The request must then declare
        #   the `wait_20261101` tool. `completed` and `failed` end the call, and `failed`
        #   means the same as `is_error: true`. `status` and `is_error` cannot be sent
        #   together. Without `status`, the call ends as `failed` if `is_error` is true, and
        #   as `completed` otherwise.
        #
        #   @return [Symbol, Anthropic::Models::Beta::BetaToolResultBlockParam::Status, nil]
        optional :status, enum: -> { Anthropic::Beta::BetaToolResultBlockParam::Status }

        # @!attribute toolset_name
        #   For a toolset member tool_result, the toolset family of the paired tool_use.
        #
        #   @return [String, nil]
        optional :toolset_name, String, nil?: true

        # @!method initialize(tool_use_id:, cache_control: nil, content: nil, is_error: nil, status: nil, toolset_name: nil, type: :tool_result)
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaToolResultBlockParam} for more details.
        #
        #   @param tool_use_id [String]
        #
        #   @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Create a cache control breakpoint at this content block.
        #
        #   @param content [String, Array<Anthropic::Models::Beta::BetaTextBlockParam, Anthropic::Models::Beta::BetaImageBlockParam, Anthropic::Models::Beta::BetaSearchResultBlockParam, Anthropic::Models::Beta::BetaRequestDocumentBlock, Anthropic::Models::Beta::BetaToolReferenceBlockParam, Anthropic::Models::Beta::BetaBrowserStateBlockParam>]
        #
        #   @param is_error [Boolean]
        #
        #   @param status [Symbol, Anthropic::Models::Beta::BetaToolResultBlockParam::Status] The state of the tool call after this result. `running` keeps the call open, so
        #
        #   @param toolset_name [String, nil] For a toolset member tool_result, the toolset family of the paired tool_use.
        #
        #   @param type [Symbol, :tool_result]

        # @see Anthropic::Models::Beta::BetaToolResultBlockParam#content
        module Content
          extend Anthropic::Internal::Type::Union

          variant String

          variant -> { Anthropic::Models::Beta::BetaToolResultBlockParam::Content::ContentArray }

          module Content
            extend Anthropic::Internal::Type::Union

            discriminator :type

            variant :text, -> { Anthropic::Beta::BetaTextBlockParam }

            variant :image, -> { Anthropic::Beta::BetaImageBlockParam }

            variant :search_result, -> { Anthropic::Beta::BetaSearchResultBlockParam }

            variant :document, -> { Anthropic::Beta::BetaRequestDocumentBlock }

            # Tool reference block that can be included in tool_result content.
            variant :tool_reference, -> { Anthropic::Beta::BetaToolReferenceBlockParam }

            # The caller's browser state after a browser toolset member call —
            # the full inventory of open tabs, which tab is active, and any side
            # effects (tabs opened, download state changes) the call produced.
            #
            # At most one per `tool_result`, only on a non-error result answering a
            # browser toolset member `tool_use`. The server renders the
            # model-visible text from it; the model never sees the raw fields.
            variant :browser_state, -> { Anthropic::Beta::BetaBrowserStateBlockParam }

            module Type
              extend Anthropic::Internal::Type::Enum

              TEXT = :text
              IMAGE = :image
              SEARCH_RESULT = :search_result
              DOCUMENT = :document
              TOOL_REFERENCE = :tool_reference
              BROWSER_STATE = :browser_state

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::BetaTextBlockParam, Anthropic::Models::Beta::BetaImageBlockParam, Anthropic::Models::Beta::BetaSearchResultBlockParam, Anthropic::Models::Beta::BetaRequestDocumentBlock, Anthropic::Models::Beta::BetaToolReferenceBlockParam, Anthropic::Models::Beta::BetaBrowserStateBlockParam)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::BetaToolResultBlockParam::Content::Content} for more
            # details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::BetaToolResultBlockParam::Content::Content::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :text
            #
            #   @option args [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] :cache_control Create a cache control breakpoint at this content block.
            #
            #   @option args [Array<Anthropic::Models::Beta::BetaCitationCharLocationParam, Anthropic::Models::Beta::BetaCitationPageLocationParam, Anthropic::Models::Beta::BetaCitationContentBlockLocationParam, Anthropic::Models::Beta::BetaCitationWebSearchResultLocationParam, Anthropic::Models::Beta::BetaCitationSearchResultLocationParam>, nil, Anthropic::Models::Beta::BetaCitationsConfigParam, Anthropic::Models::Beta::BetaCitationsConfigParam, nil] :citations
            #
            #   @option args [Anthropic::Models::Beta::BetaBase64ImageSource, Anthropic::Models::Beta::BetaURLImageSource, Anthropic::Models::Beta::BetaFileImageSource, String, Anthropic::Models::Beta::BetaBase64PDFSource, Anthropic::Models::Beta::BetaPlainTextSource, Anthropic::Models::Beta::BetaContentBlockSource, Anthropic::Models::Beta::BetaURLPDFSource, Anthropic::Models::Beta::BetaFileDocumentSource] :source
            #
            #   @option args [Anthropic::Models::Beta::BetaImageTransformationsParam, nil] :transformations Configures the transformations the server applies to this image before the model
            #
            #   @option args [Array<Anthropic::Models::Beta::BetaTextBlockParam>] :content
            #
            #   @option args [String, String, nil] :title
            #
            #   @option args [String, nil] :context
            #
            #   @option args [String] :tool_name
            #
            #   @option args [Array<Anthropic::Models::Beta::BetaBrowserStateTabEntry>] :tabs All tabs open in the browser after this call — the full inventory, not a delta.
            #
            #   @option args [Array<Anthropic::Models::Beta::BetaBrowserStateChangeTabOpened, Anthropic::Models::Beta::BetaBrowserStateChangeDownloadStarted, Anthropic::Models::Beta::BetaBrowserStateChangeDownloadCompleted, Anthropic::Models::Beta::BetaBrowserStateChangeDownloadFailed>, nil] :state_changes Tabs opened and download state changes during this call. "Nothing to report" is
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::BetaTextBlockParam, Anthropic::Models::Beta::BetaImageBlockParam, Anthropic::Models::Beta::BetaSearchResultBlockParam, Anthropic::Models::Beta::BetaRequestDocumentBlock, Anthropic::Models::Beta::BetaToolReferenceBlockParam, Anthropic::Models::Beta::BetaBrowserStateBlockParam]
            def self.new(type:, **args)
              case type.to_sym
              when :text
                Anthropic::Beta::BetaTextBlockParam.new(**args)
              when :image
                Anthropic::Beta::BetaImageBlockParam.new(**args)
              when :search_result
                Anthropic::Beta::BetaSearchResultBlockParam.new(**args)
              when :document
                Anthropic::Beta::BetaRequestDocumentBlock.new(**args)
              when :tool_reference
                Anthropic::Beta::BetaToolReferenceBlockParam.new(**args)
              when :browser_state
                Anthropic::Beta::BetaBrowserStateBlockParam.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end

          # @!method self.variants
          #   @return [Array(String, Array<Anthropic::Models::Beta::BetaTextBlockParam, Anthropic::Models::Beta::BetaImageBlockParam, Anthropic::Models::Beta::BetaSearchResultBlockParam, Anthropic::Models::Beta::BetaRequestDocumentBlock, Anthropic::Models::Beta::BetaToolReferenceBlockParam, Anthropic::Models::Beta::BetaBrowserStateBlockParam>)]

          # @type [Anthropic::Internal::Type::Converter]
          ContentArray =
            Anthropic::Internal::Type::ArrayOf[
              union: -> { Anthropic::Beta::BetaToolResultBlockParam::Content::Content }
            ]
        end

        # The state of the tool call after this result. `running` keeps the call open, so
        # that later `user` messages can send more results for it. `running` works only
        # for a call to a custom tool that the request defines, and only when the model
        # made that call directly, not from code execution. The request must then declare
        # the `wait_20261101` tool. `completed` and `failed` end the call, and `failed`
        # means the same as `is_error: true`. `status` and `is_error` cannot be sent
        # together. Without `status`, the call ends as `failed` if `is_error` is true, and
        # as `completed` otherwise.
        #
        # @see Anthropic::Models::Beta::BetaToolResultBlockParam#status
        module Status
          extend Anthropic::Internal::Type::Enum

          RUNNING = :running
          COMPLETED = :completed
          FAILED = :failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaToolResultBlockParam = Beta::BetaToolResultBlockParam
  end
end
