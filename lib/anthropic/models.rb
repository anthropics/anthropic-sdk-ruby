# frozen_string_literal: true

module Anthropic
  [Internal::Type::BaseModel, *Internal::Type::BaseModel.subclasses].each do |cls|
    cls.define_sorbet_constant!(:OrHash) { T.type_alias { T.any(cls, Anthropic::Internal::AnyHash) } }
  end

  Anthropic::Internal::Util.walk_namespaces(Anthropic::Models).each do |mod|
    case mod
    in Anthropic::Internal::Type::Enum | Anthropic::Internal::Type::Union
      mod.constants.each do |name|
        case mod.const_get(name)
        in true | false
          mod.define_sorbet_constant!(:TaggedBoolean) { T.type_alias { T::Boolean } }
          mod.define_sorbet_constant!(:OrBoolean) { T.type_alias { T::Boolean } }
        in Integer
          mod.define_sorbet_constant!(:TaggedInteger) { T.type_alias { Integer } }
          mod.define_sorbet_constant!(:OrInteger) { T.type_alias { Integer } }
        in Float
          mod.define_sorbet_constant!(:TaggedFloat) { T.type_alias { Float } }
          mod.define_sorbet_constant!(:OrFloat) { T.type_alias { Float } }
        in Symbol
          mod.define_sorbet_constant!(:TaggedSymbol) { T.type_alias { Symbol } }
          mod.define_sorbet_constant!(:OrSymbol) { T.type_alias { T.any(Symbol, String) } }
        else
        end
      end
    else
    end
  end

  Anthropic::Internal::Util
    .walk_namespaces(Anthropic::Models)
    .lazy
    .grep(Anthropic::Internal::Type::Union)
    .each do |mod|
    const = :Variants
    next if mod.sorbet_constant_defined?(const)

    mod.define_sorbet_constant!(const) { T.type_alias { mod.to_sorbet_type } }
  end

  AnthropicBeta = Anthropic::Models::AnthropicBeta

  APIErrorObject = Anthropic::Models::APIErrorObject

  APIKeyRequesterUnconfirmedError = Anthropic::Models::APIKeyRequesterUnconfirmedError

  APIKeyRequesterUnconfirmedErrorDetails = Anthropic::Models::APIKeyRequesterUnconfirmedErrorDetails

  AssistantMessageParam = Anthropic::Models::AssistantMessageParam

  AuthenticationError = Anthropic::Models::AuthenticationError

  AuthenticationErrorObject = Anthropic::Models::AuthenticationErrorObject

  AvailableToolsLimitExceededError = Anthropic::Models::AvailableToolsLimitExceededError

  AvailableToolsLimitExceededErrorDetails = Anthropic::Models::AvailableToolsLimitExceededErrorDetails

  Base64ImageSource = Anthropic::Models::Base64ImageSource

  Base64PDFSource = Anthropic::Models::Base64PDFSource

  BashCodeExecutionOutputBlock = Anthropic::Models::BashCodeExecutionOutputBlock

  BashCodeExecutionOutputBlockParam = Anthropic::Models::BashCodeExecutionOutputBlockParam

  BashCodeExecutionResultBlock = Anthropic::Models::BashCodeExecutionResultBlock

  BashCodeExecutionResultBlockParam = Anthropic::Models::BashCodeExecutionResultBlockParam

  BashCodeExecutionToolResultBlock = Anthropic::Models::BashCodeExecutionToolResultBlock

  BashCodeExecutionToolResultBlockParam = Anthropic::Models::BashCodeExecutionToolResultBlockParam

  BashCodeExecutionToolResultError = Anthropic::Models::BashCodeExecutionToolResultError

  BashCodeExecutionToolResultErrorCode = Anthropic::Models::BashCodeExecutionToolResultErrorCode

  BashCodeExecutionToolResultErrorObject = Anthropic::Models::BashCodeExecutionToolResultErrorObject

  BashCodeExecutionToolResultErrorParam = Anthropic::Models::BashCodeExecutionToolResultErrorParam

  Beta = Anthropic::Models::Beta

  BetaAPIError = Anthropic::Models::BetaAPIError

  BetaAPIErrorObject = Anthropic::Models::BetaAPIErrorObject

  BetaAuthenticationError = Anthropic::Models::BetaAuthenticationError

  BetaAuthenticationErrorObject = Anthropic::Models::BetaAuthenticationErrorObject

  BetaBillingError = Anthropic::Models::BetaBillingError

  BetaBillingErrorObject = Anthropic::Models::BetaBillingErrorObject

  BetaCMEKNotRuledOutError = Anthropic::Models::BetaCMEKNotRuledOutError

  BetaCMEKNotRuledOutErrorDetails = Anthropic::Models::BetaCMEKNotRuledOutErrorDetails

  BetaCMEKOperationUnsupportedError = Anthropic::Models::BetaCMEKOperationUnsupportedError

  BetaCMEKOperationUnsupportedErrorDetails = Anthropic::Models::BetaCMEKOperationUnsupportedErrorDetails

  BetaCredentialAlreadyExistsError = Anthropic::Models::BetaCredentialAlreadyExistsError

  BetaCredentialAlreadyExistsErrorDetails = Anthropic::Models::BetaCredentialAlreadyExistsErrorDetails

  BetaCredentialAuthRequiredError = Anthropic::Models::BetaCredentialAuthRequiredError

  BetaCredentialAuthRequiredErrorDetails = Anthropic::Models::BetaCredentialAuthRequiredErrorDetails

  BetaCredentialHostInUseError = Anthropic::Models::BetaCredentialHostInUseError

  BetaCredentialHostInUseErrorDetails = Anthropic::Models::BetaCredentialHostInUseErrorDetails

  BetaCredentialHostNotAllowedError = Anthropic::Models::BetaCredentialHostNotAllowedError

  BetaCredentialHostNotAllowedErrorDetails = Anthropic::Models::BetaCredentialHostNotAllowedErrorDetails

  BetaCredentialHostRestrictedError = Anthropic::Models::BetaCredentialHostRestrictedError

  BetaCredentialHostRestrictedErrorDetails = Anthropic::Models::BetaCredentialHostRestrictedErrorDetails

  BetaCredentialLimitExceededError = Anthropic::Models::BetaCredentialLimitExceededError

  BetaCredentialLimitExceededErrorDetails = Anthropic::Models::BetaCredentialLimitExceededErrorDetails

  BetaCredentialReadOnlyError = Anthropic::Models::BetaCredentialReadOnlyError

  BetaCredentialReadOnlyErrorDetails = Anthropic::Models::BetaCredentialReadOnlyErrorDetails

  BetaCurrency = Anthropic::Models::BetaCurrency

  BetaError = Anthropic::Models::BetaError

  BetaErrorObject = Anthropic::Models::BetaErrorObject

  BetaErrorResponse = Anthropic::Models::BetaErrorResponse

  BetaExternalKeyNotFoundError = Anthropic::Models::BetaExternalKeyNotFoundError

  BetaExternalKeyNotFoundErrorDetails = Anthropic::Models::BetaExternalKeyNotFoundErrorDetails

  BetaExternalKeyProviderMismatchError = Anthropic::Models::BetaExternalKeyProviderMismatchError

  BetaExternalKeyProviderMismatchErrorDetails = Anthropic::Models::BetaExternalKeyProviderMismatchErrorDetails

  BetaGatewayTimeoutError = Anthropic::Models::BetaGatewayTimeoutError

  BetaGatewayTimeoutErrorObject = Anthropic::Models::BetaGatewayTimeoutErrorObject

  BetaGCPProjectControlledByAnotherOrganizationError =
    Anthropic::Models::BetaGCPProjectControlledByAnotherOrganizationError

  BetaGCPProjectControlledByAnotherOrganizationErrorDetails =
    Anthropic::Models::BetaGCPProjectControlledByAnotherOrganizationErrorDetails

  BetaGCPProjectNotVerifiedError = Anthropic::Models::BetaGCPProjectNotVerifiedError

  BetaGCPProjectNotVerifiedErrorDetails = Anthropic::Models::BetaGCPProjectNotVerifiedErrorDetails

  BetaInvalidRequestError = Anthropic::Models::BetaInvalidRequestError

  BetaInvalidRequestErrorObject = Anthropic::Models::BetaInvalidRequestErrorObject

  BetaIPNotInAllowedRangeError = Anthropic::Models::BetaIPNotInAllowedRangeError

  BetaIPNotInAllowedRangeErrorDetails = Anthropic::Models::BetaIPNotInAllowedRangeErrorDetails

  BetaMCPServerNameInvalidError = Anthropic::Models::BetaMCPServerNameInvalidError

  BetaMCPServerNameInvalidErrorDetails = Anthropic::Models::BetaMCPServerNameInvalidErrorDetails

  BetaMonetaryAmount = Anthropic::Models::BetaMonetaryAmount

  BetaNotFoundError = Anthropic::Models::BetaNotFoundError

  BetaNotFoundErrorObject = Anthropic::Models::BetaNotFoundErrorObject

  BetaOrganizationMCPServersDisabledError = Anthropic::Models::BetaOrganizationMCPServersDisabledError

  BetaOrganizationMCPServersDisabledErrorDetails =
    Anthropic::Models::BetaOrganizationMCPServersDisabledErrorDetails

  BetaOrganizationNotEnrolledInBetaError = Anthropic::Models::BetaOrganizationNotEnrolledInBetaError

  BetaOrganizationNotEnrolledInBetaErrorDetails =
    Anthropic::Models::BetaOrganizationNotEnrolledInBetaErrorDetails

  BetaOverloadedError = Anthropic::Models::BetaOverloadedError

  BetaOverloadedErrorObject = Anthropic::Models::BetaOverloadedErrorObject

  BetaPermissionError = Anthropic::Models::BetaPermissionError

  BetaPermissionErrorObject = Anthropic::Models::BetaPermissionErrorObject

  BetaRateLimitError = Anthropic::Models::BetaRateLimitError

  BetaRateLimitErrorObject = Anthropic::Models::BetaRateLimitErrorObject

  BetaRegionNotSupportedError = Anthropic::Models::BetaRegionNotSupportedError

  BetaRegionNotSupportedErrorDetails = Anthropic::Models::BetaRegionNotSupportedErrorDetails

  BetaRemoteSessionsNotEnabledError = Anthropic::Models::BetaRemoteSessionsNotEnabledError

  BetaRemoteSessionsNotEnabledErrorDetails = Anthropic::Models::BetaRemoteSessionsNotEnabledErrorDetails

  BetaRequestBodyTimeoutError = Anthropic::Models::BetaRequestBodyTimeoutError

  BetaRequestBodyTimeoutErrorDetails = Anthropic::Models::BetaRequestBodyTimeoutErrorDetails

  BetaStorageInUseError = Anthropic::Models::BetaStorageInUseError

  BetaStorageInUseErrorDetails = Anthropic::Models::BetaStorageInUseErrorDetails

  BetaStorageNotApprovedError = Anthropic::Models::BetaStorageNotApprovedError

  BetaStorageNotApprovedErrorDetails = Anthropic::Models::BetaStorageNotApprovedErrorDetails

  BillingError = Anthropic::Models::BillingError

  BillingErrorObject = Anthropic::Models::BillingErrorObject

  BrowserClickTarget = Anthropic::Models::BrowserClickTarget

  BrowserCloseTabConfig = Anthropic::Models::BrowserCloseTabConfig

  BrowserCloseTabInput = Anthropic::Models::BrowserCloseTabInput

  BrowserCloseTabToolUseBlock = Anthropic::Models::BrowserCloseTabToolUseBlock

  BrowserCoordinateTarget = Anthropic::Models::BrowserCoordinateTarget

  BrowserDoubleClickConfig = Anthropic::Models::BrowserDoubleClickConfig

  BrowserDoubleClickInput = Anthropic::Models::BrowserDoubleClickInput

  BrowserDoubleClickToolUseBlock = Anthropic::Models::BrowserDoubleClickToolUseBlock

  BrowserFileUploadConfig = Anthropic::Models::BrowserFileUploadConfig

  BrowserFileUploadInput = Anthropic::Models::BrowserFileUploadInput

  BrowserFileUploadToolUseBlock = Anthropic::Models::BrowserFileUploadToolUseBlock

  BrowserFindConfig = Anthropic::Models::BrowserFindConfig

  BrowserFindInput = Anthropic::Models::BrowserFindInput

  BrowserFindToolUseBlock = Anthropic::Models::BrowserFindToolUseBlock

  BrowserFormInputConfig = Anthropic::Models::BrowserFormInputConfig

  BrowserFormInputInput = Anthropic::Models::BrowserFormInputInput

  BrowserFormInputToolUseBlock = Anthropic::Models::BrowserFormInputToolUseBlock

  BrowserFormInputValue = Anthropic::Models::BrowserFormInputValue

  BrowserGetPageTextConfig = Anthropic::Models::BrowserGetPageTextConfig

  BrowserGetPageTextInput = Anthropic::Models::BrowserGetPageTextInput

  BrowserGetPageTextToolUseBlock = Anthropic::Models::BrowserGetPageTextToolUseBlock

  BrowserHoldKeyConfig = Anthropic::Models::BrowserHoldKeyConfig

  BrowserHoldKeyInput = Anthropic::Models::BrowserHoldKeyInput

  BrowserHoldKeyToolUseBlock = Anthropic::Models::BrowserHoldKeyToolUseBlock

  BrowserHoverConfig = Anthropic::Models::BrowserHoverConfig

  BrowserHoverInput = Anthropic::Models::BrowserHoverInput

  BrowserHoverToolUseBlock = Anthropic::Models::BrowserHoverToolUseBlock

  BrowserJavascriptExecConfig = Anthropic::Models::BrowserJavascriptExecConfig

  BrowserJavascriptExecInput = Anthropic::Models::BrowserJavascriptExecInput

  BrowserJavascriptExecToolUseBlock = Anthropic::Models::BrowserJavascriptExecToolUseBlock

  BrowserKeyConfig = Anthropic::Models::BrowserKeyConfig

  BrowserKeyInput = Anthropic::Models::BrowserKeyInput

  BrowserKeyToolUseBlock = Anthropic::Models::BrowserKeyToolUseBlock

  BrowserLeftClickConfig = Anthropic::Models::BrowserLeftClickConfig

  BrowserLeftClickDragConfig = Anthropic::Models::BrowserLeftClickDragConfig

  BrowserLeftClickDragInput = Anthropic::Models::BrowserLeftClickDragInput

  BrowserLeftClickDragToolUseBlock = Anthropic::Models::BrowserLeftClickDragToolUseBlock

  BrowserLeftClickInput = Anthropic::Models::BrowserLeftClickInput

  BrowserLeftClickToolUseBlock = Anthropic::Models::BrowserLeftClickToolUseBlock

  BrowserLeftMouseDownConfig = Anthropic::Models::BrowserLeftMouseDownConfig

  BrowserLeftMouseDownInput = Anthropic::Models::BrowserLeftMouseDownInput

  BrowserLeftMouseDownToolUseBlock = Anthropic::Models::BrowserLeftMouseDownToolUseBlock

  BrowserLeftMouseUpConfig = Anthropic::Models::BrowserLeftMouseUpConfig

  BrowserLeftMouseUpInput = Anthropic::Models::BrowserLeftMouseUpInput

  BrowserLeftMouseUpToolUseBlock = Anthropic::Models::BrowserLeftMouseUpToolUseBlock

  BrowserListTabsConfig = Anthropic::Models::BrowserListTabsConfig

  BrowserListTabsInput = Anthropic::Models::BrowserListTabsInput

  BrowserListTabsToolUseBlock = Anthropic::Models::BrowserListTabsToolUseBlock

  BrowserMiddleClickConfig = Anthropic::Models::BrowserMiddleClickConfig

  BrowserMiddleClickInput = Anthropic::Models::BrowserMiddleClickInput

  BrowserMiddleClickToolUseBlock = Anthropic::Models::BrowserMiddleClickToolUseBlock

  BrowserMouseMoveConfig = Anthropic::Models::BrowserMouseMoveConfig

  BrowserMouseMoveInput = Anthropic::Models::BrowserMouseMoveInput

  BrowserMouseMoveToolUseBlock = Anthropic::Models::BrowserMouseMoveToolUseBlock

  BrowserNavigateConfig = Anthropic::Models::BrowserNavigateConfig

  BrowserNavigateInput = Anthropic::Models::BrowserNavigateInput

  BrowserNavigateToolUseBlock = Anthropic::Models::BrowserNavigateToolUseBlock

  BrowserNewTabConfig = Anthropic::Models::BrowserNewTabConfig

  BrowserNewTabInput = Anthropic::Models::BrowserNewTabInput

  BrowserNewTabToolUseBlock = Anthropic::Models::BrowserNewTabToolUseBlock

  BrowserReadConsoleConfig = Anthropic::Models::BrowserReadConsoleConfig

  BrowserReadConsoleInput = Anthropic::Models::BrowserReadConsoleInput

  BrowserReadConsoleToolUseBlock = Anthropic::Models::BrowserReadConsoleToolUseBlock

  BrowserReadNetworkConfig = Anthropic::Models::BrowserReadNetworkConfig

  BrowserReadNetworkInput = Anthropic::Models::BrowserReadNetworkInput

  BrowserReadNetworkToolUseBlock = Anthropic::Models::BrowserReadNetworkToolUseBlock

  BrowserReadPageConfig = Anthropic::Models::BrowserReadPageConfig

  BrowserReadPageFilter = Anthropic::Models::BrowserReadPageFilter

  BrowserReadPageInput = Anthropic::Models::BrowserReadPageInput

  BrowserReadPageToolUseBlock = Anthropic::Models::BrowserReadPageToolUseBlock

  BrowserRefTarget = Anthropic::Models::BrowserRefTarget

  BrowserRightClickConfig = Anthropic::Models::BrowserRightClickConfig

  BrowserRightClickInput = Anthropic::Models::BrowserRightClickInput

  BrowserRightClickToolUseBlock = Anthropic::Models::BrowserRightClickToolUseBlock

  BrowserScreenshotConfig = Anthropic::Models::BrowserScreenshotConfig

  BrowserScreenshotInput = Anthropic::Models::BrowserScreenshotInput

  BrowserScreenshotToolUseBlock = Anthropic::Models::BrowserScreenshotToolUseBlock

  BrowserScrollConfig = Anthropic::Models::BrowserScrollConfig

  BrowserScrollDirection = Anthropic::Models::BrowserScrollDirection

  BrowserScrollInput = Anthropic::Models::BrowserScrollInput

  BrowserScrollToConfig = Anthropic::Models::BrowserScrollToConfig

  BrowserScrollToInput = Anthropic::Models::BrowserScrollToInput

  BrowserScrollToolUseBlock = Anthropic::Models::BrowserScrollToolUseBlock

  BrowserScrollToToolUseBlock = Anthropic::Models::BrowserScrollToToolUseBlock

  BrowserStateBlockParam = Anthropic::Models::BrowserStateBlockParam

  BrowserStateChange = Anthropic::Models::BrowserStateChange

  BrowserStateChangeDownloadCompleted = Anthropic::Models::BrowserStateChangeDownloadCompleted

  BrowserStateChangeDownloadFailed = Anthropic::Models::BrowserStateChangeDownloadFailed

  BrowserStateChangeDownloadStarted = Anthropic::Models::BrowserStateChangeDownloadStarted

  BrowserStateChangeTabOpened = Anthropic::Models::BrowserStateChangeTabOpened

  BrowserStateTabEntry = Anthropic::Models::BrowserStateTabEntry

  BrowserSwitchTabConfig = Anthropic::Models::BrowserSwitchTabConfig

  BrowserSwitchTabInput = Anthropic::Models::BrowserSwitchTabInput

  BrowserSwitchTabToolUseBlock = Anthropic::Models::BrowserSwitchTabToolUseBlock

  BrowserToolset20260801 = Anthropic::Models::BrowserToolset20260801

  BrowserToolsetConfigs = Anthropic::Models::BrowserToolsetConfigs

  BrowserToolUseBlock = Anthropic::Models::BrowserToolUseBlock

  BrowserTripleClickConfig = Anthropic::Models::BrowserTripleClickConfig

  BrowserTripleClickInput = Anthropic::Models::BrowserTripleClickInput

  BrowserTripleClickToolUseBlock = Anthropic::Models::BrowserTripleClickToolUseBlock

  BrowserTypeConfig = Anthropic::Models::BrowserTypeConfig

  BrowserTypeInput = Anthropic::Models::BrowserTypeInput

  BrowserTypeToolUseBlock = Anthropic::Models::BrowserTypeToolUseBlock

  BrowserWaitConfig = Anthropic::Models::BrowserWaitConfig

  BrowserWaitInput = Anthropic::Models::BrowserWaitInput

  BrowserWaitToolUseBlock = Anthropic::Models::BrowserWaitToolUseBlock

  BrowserZoomConfig = Anthropic::Models::BrowserZoomConfig

  BrowserZoomInput = Anthropic::Models::BrowserZoomInput

  BrowserZoomToolUseBlock = Anthropic::Models::BrowserZoomToolUseBlock

  CacheControlEphemeral = Anthropic::Models::CacheControlEphemeral

  CacheCreation = Anthropic::Models::CacheCreation

  CacheMissMessagesChanged = Anthropic::Models::CacheMissMessagesChanged

  CacheMissModelChanged = Anthropic::Models::CacheMissModelChanged

  CacheMissPreviousMessageNotFound = Anthropic::Models::CacheMissPreviousMessageNotFound

  CacheMissReason = Anthropic::Models::CacheMissReason

  CacheMissSystemChanged = Anthropic::Models::CacheMissSystemChanged

  CacheMissToolsChanged = Anthropic::Models::CacheMissToolsChanged

  CacheMissUnavailable = Anthropic::Models::CacheMissUnavailable

  CapabilitySupport = Anthropic::Models::CapabilitySupport

  ChangeOutcomeUnknownError = Anthropic::Models::ChangeOutcomeUnknownError

  ChangeOutcomeUnknownErrorDetails = Anthropic::Models::ChangeOutcomeUnknownErrorDetails

  CitationCharLocation = Anthropic::Models::CitationCharLocation

  CitationCharLocationParam = Anthropic::Models::CitationCharLocationParam

  CitationContentBlockLocation = Anthropic::Models::CitationContentBlockLocation

  CitationContentBlockLocationParam = Anthropic::Models::CitationContentBlockLocationParam

  CitationPageLocation = Anthropic::Models::CitationPageLocation

  CitationPageLocationParam = Anthropic::Models::CitationPageLocationParam

  CitationsConfig = Anthropic::Models::CitationsConfig

  CitationsConfigParam = Anthropic::Models::CitationsConfigParam

  CitationsDelta = Anthropic::Models::CitationsDelta

  CitationSearchResultLocationParam = Anthropic::Models::CitationSearchResultLocationParam

  CitationsSearchResultLocation = Anthropic::Models::CitationsSearchResultLocation

  CitationsWebSearchResultLocation = Anthropic::Models::CitationsWebSearchResultLocation

  CitationWebSearchResultLocationParam = Anthropic::Models::CitationWebSearchResultLocationParam

  ClaudeCodeKeyCreatorNotMemberError = Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError

  ClaudeCodeKeyCreatorNotMemberErrorDetails = Anthropic::Models::ClaudeCodeKeyCreatorNotMemberErrorDetails

  ClaudeCodeVersionTooOldError = Anthropic::Models::ClaudeCodeVersionTooOldError

  ClaudeCodeVersionTooOldErrorDetails = Anthropic::Models::ClaudeCodeVersionTooOldErrorDetails

  CMEKContextUnavailableError = Anthropic::Models::CMEKContextUnavailableError

  CMEKContextUnavailableErrorDetails = Anthropic::Models::CMEKContextUnavailableErrorDetails

  CMEKKeyDisabledError = Anthropic::Models::CMEKKeyDisabledError

  CMEKKeyDisabledErrorDetails = Anthropic::Models::CMEKKeyDisabledErrorDetails

  CMEKKeyNetworkBlockedError = Anthropic::Models::CMEKKeyNetworkBlockedError

  CMEKKeyNetworkBlockedErrorDetails = Anthropic::Models::CMEKKeyNetworkBlockedErrorDetails

  CMEKKeyUnreachableError = Anthropic::Models::CMEKKeyUnreachableError

  CMEKKeyUnreachableErrorDetails = Anthropic::Models::CMEKKeyUnreachableErrorDetails

  CMEKNotApprovedError = Anthropic::Models::CMEKNotApprovedError

  CMEKNotApprovedErrorDetails = Anthropic::Models::CMEKNotApprovedErrorDetails

  CodeExecutionOutputBlock = Anthropic::Models::CodeExecutionOutputBlock

  CodeExecutionOutputBlockParam = Anthropic::Models::CodeExecutionOutputBlockParam

  CodeExecutionResultBlock = Anthropic::Models::CodeExecutionResultBlock

  CodeExecutionResultBlockParam = Anthropic::Models::CodeExecutionResultBlockParam

  CodeExecutionTool20250522 = Anthropic::Models::CodeExecutionTool20250522

  CodeExecutionTool20250825 = Anthropic::Models::CodeExecutionTool20250825

  CodeExecutionTool20260120 = Anthropic::Models::CodeExecutionTool20260120

  CodeExecutionTool20260521 = Anthropic::Models::CodeExecutionTool20260521

  CodeExecutionToolResultBlock = Anthropic::Models::CodeExecutionToolResultBlock

  CodeExecutionToolResultBlockContent = Anthropic::Models::CodeExecutionToolResultBlockContent

  CodeExecutionToolResultBlockParam = Anthropic::Models::CodeExecutionToolResultBlockParam

  CodeExecutionToolResultBlockParamContent = Anthropic::Models::CodeExecutionToolResultBlockParamContent

  CodeExecutionToolResultError = Anthropic::Models::CodeExecutionToolResultError

  CodeExecutionToolResultErrorCode = Anthropic::Models::CodeExecutionToolResultErrorCode

  CodeExecutionToolResultErrorObject = Anthropic::Models::CodeExecutionToolResultErrorObject

  CodeExecutionToolResultErrorParam = Anthropic::Models::CodeExecutionToolResultErrorParam

  CompactionBlockAmbiguousError = Anthropic::Models::CompactionBlockAmbiguousError

  CompactionBlockAmbiguousErrorDetails = Anthropic::Models::CompactionBlockAmbiguousErrorDetails

  CompactionBlockMisplacedError = Anthropic::Models::CompactionBlockMisplacedError

  CompactionBlockMisplacedErrorDetails = Anthropic::Models::CompactionBlockMisplacedErrorDetails

  CompactionContentMismatchError = Anthropic::Models::CompactionContentMismatchError

  CompactionContentMismatchErrorDetails = Anthropic::Models::CompactionContentMismatchErrorDetails

  CompactionIncompleteTurnError = Anthropic::Models::CompactionIncompleteTurnError

  CompactionIncompleteTurnErrorDetails = Anthropic::Models::CompactionIncompleteTurnErrorDetails

  CompactionNothingToSummarizeError = Anthropic::Models::CompactionNothingToSummarizeError

  CompactionNothingToSummarizeErrorDetails = Anthropic::Models::CompactionNothingToSummarizeErrorDetails

  CompactionSignatureInvalidError = Anthropic::Models::CompactionSignatureInvalidError

  CompactionSignatureInvalidErrorDetails = Anthropic::Models::CompactionSignatureInvalidErrorDetails

  CompactionToolChangesMismatchError = Anthropic::Models::CompactionToolChangesMismatchError

  CompactionToolChangesMismatchErrorDetails = Anthropic::Models::CompactionToolChangesMismatchErrorDetails

  CompactionTooManyToolReferencesError = Anthropic::Models::CompactionTooManyToolReferencesError

  CompactionTooManyToolReferencesErrorDetails = Anthropic::Models::CompactionTooManyToolReferencesErrorDetails

  CompactionUnavailableError = Anthropic::Models::CompactionUnavailableError

  CompactionUnavailableErrorDetails = Anthropic::Models::CompactionUnavailableErrorDetails

  ComputerCursorPositionConfig = Anthropic::Models::ComputerCursorPositionConfig

  ComputerCursorPositionInput = Anthropic::Models::ComputerCursorPositionInput

  ComputerCursorPositionToolUseBlock = Anthropic::Models::ComputerCursorPositionToolUseBlock

  ComputerDoubleClickConfig = Anthropic::Models::ComputerDoubleClickConfig

  ComputerDoubleClickInput = Anthropic::Models::ComputerDoubleClickInput

  ComputerDoubleClickToolUseBlock = Anthropic::Models::ComputerDoubleClickToolUseBlock

  ComputerHoldKeyConfig = Anthropic::Models::ComputerHoldKeyConfig

  ComputerHoldKeyInput = Anthropic::Models::ComputerHoldKeyInput

  ComputerHoldKeyToolUseBlock = Anthropic::Models::ComputerHoldKeyToolUseBlock

  ComputerKeyConfig = Anthropic::Models::ComputerKeyConfig

  ComputerKeyInput = Anthropic::Models::ComputerKeyInput

  ComputerKeyToolUseBlock = Anthropic::Models::ComputerKeyToolUseBlock

  ComputerLeftClickConfig = Anthropic::Models::ComputerLeftClickConfig

  ComputerLeftClickDragConfig = Anthropic::Models::ComputerLeftClickDragConfig

  ComputerLeftClickDragInput = Anthropic::Models::ComputerLeftClickDragInput

  ComputerLeftClickDragToolUseBlock = Anthropic::Models::ComputerLeftClickDragToolUseBlock

  ComputerLeftClickInput = Anthropic::Models::ComputerLeftClickInput

  ComputerLeftClickToolUseBlock = Anthropic::Models::ComputerLeftClickToolUseBlock

  ComputerLeftMouseDownConfig = Anthropic::Models::ComputerLeftMouseDownConfig

  ComputerLeftMouseDownInput = Anthropic::Models::ComputerLeftMouseDownInput

  ComputerLeftMouseDownToolUseBlock = Anthropic::Models::ComputerLeftMouseDownToolUseBlock

  ComputerLeftMouseUpConfig = Anthropic::Models::ComputerLeftMouseUpConfig

  ComputerLeftMouseUpInput = Anthropic::Models::ComputerLeftMouseUpInput

  ComputerLeftMouseUpToolUseBlock = Anthropic::Models::ComputerLeftMouseUpToolUseBlock

  ComputerMiddleClickConfig = Anthropic::Models::ComputerMiddleClickConfig

  ComputerMiddleClickInput = Anthropic::Models::ComputerMiddleClickInput

  ComputerMiddleClickToolUseBlock = Anthropic::Models::ComputerMiddleClickToolUseBlock

  ComputerMouseMoveConfig = Anthropic::Models::ComputerMouseMoveConfig

  ComputerMouseMoveInput = Anthropic::Models::ComputerMouseMoveInput

  ComputerMouseMoveToolUseBlock = Anthropic::Models::ComputerMouseMoveToolUseBlock

  ComputerRightClickConfig = Anthropic::Models::ComputerRightClickConfig

  ComputerRightClickInput = Anthropic::Models::ComputerRightClickInput

  ComputerRightClickToolUseBlock = Anthropic::Models::ComputerRightClickToolUseBlock

  ComputerScreenshotConfig = Anthropic::Models::ComputerScreenshotConfig

  ComputerScreenshotInput = Anthropic::Models::ComputerScreenshotInput

  ComputerScreenshotToolUseBlock = Anthropic::Models::ComputerScreenshotToolUseBlock

  ComputerScrollConfig = Anthropic::Models::ComputerScrollConfig

  ComputerScrollDirection = Anthropic::Models::ComputerScrollDirection

  ComputerScrollInput = Anthropic::Models::ComputerScrollInput

  ComputerScrollToolUseBlock = Anthropic::Models::ComputerScrollToolUseBlock

  ComputerToolset20260801 = Anthropic::Models::ComputerToolset20260801

  ComputerToolsetConfigs = Anthropic::Models::ComputerToolsetConfigs

  ComputerToolUseBlock = Anthropic::Models::ComputerToolUseBlock

  ComputerTripleClickConfig = Anthropic::Models::ComputerTripleClickConfig

  ComputerTripleClickInput = Anthropic::Models::ComputerTripleClickInput

  ComputerTripleClickToolUseBlock = Anthropic::Models::ComputerTripleClickToolUseBlock

  ComputerTypeConfig = Anthropic::Models::ComputerTypeConfig

  ComputerTypeInput = Anthropic::Models::ComputerTypeInput

  ComputerTypeToolUseBlock = Anthropic::Models::ComputerTypeToolUseBlock

  ComputerWaitConfig = Anthropic::Models::ComputerWaitConfig

  ComputerWaitInput = Anthropic::Models::ComputerWaitInput

  ComputerWaitToolUseBlock = Anthropic::Models::ComputerWaitToolUseBlock

  ComputerZoomConfig = Anthropic::Models::ComputerZoomConfig

  ComputerZoomInput = Anthropic::Models::ComputerZoomInput

  ComputerZoomToolUseBlock = Anthropic::Models::ComputerZoomToolUseBlock

  ConcurrentMembershipChangeError = Anthropic::Models::ConcurrentMembershipChangeError

  ConcurrentMembershipChangeErrorDetails = Anthropic::Models::ConcurrentMembershipChangeErrorDetails

  Container = Anthropic::Models::Container

  ContainerParams = Anthropic::Models::ContainerParams

  ContainerSkill = Anthropic::Models::ContainerSkill

  ContainerUploadBlock = Anthropic::Models::ContainerUploadBlock

  ContainerUploadBlockParam = Anthropic::Models::ContainerUploadBlockParam

  ContentBlock = Anthropic::Models::ContentBlock

  ContentBlockParam = Anthropic::Models::ContentBlockParam

  ContentBlockSource = Anthropic::Models::ContentBlockSource

  ContentBlockSourceContent = Anthropic::Models::ContentBlockSourceContent

  ContextManagementCapability = Anthropic::Models::ContextManagementCapability

  ContractSpendLimitReachedError = Anthropic::Models::ContractSpendLimitReachedError

  ContractSpendLimitReachedErrorDetails = Anthropic::Models::ContractSpendLimitReachedErrorDetails

  DeletedFile = Anthropic::Models::DeletedFile

  DeletedSkill = Anthropic::Models::DeletedSkill

  DeletedUserProfile = Anthropic::Models::DeletedUserProfile

  Diagnostics = Anthropic::Models::Diagnostics

  DiagnosticsParam = Anthropic::Models::DiagnosticsParam

  DirectCaller = Anthropic::Models::DirectCaller

  DocumentBlock = Anthropic::Models::DocumentBlock

  DocumentBlockParam = Anthropic::Models::DocumentBlockParam

  DocumentTextLimitExceededError = Anthropic::Models::DocumentTextLimitExceededError

  DocumentTextLimitExceededErrorDetails = Anthropic::Models::DocumentTextLimitExceededErrorDetails

  EffortCapability = Anthropic::Models::EffortCapability

  EncryptedCodeExecutionResultBlock = Anthropic::Models::EncryptedCodeExecutionResultBlock

  EncryptedCodeExecutionResultBlockParam = Anthropic::Models::EncryptedCodeExecutionResultBlockParam

  EnforcedSpendLimitReachedError = Anthropic::Models::EnforcedSpendLimitReachedError

  EnforcedSpendLimitReachedErrorDetails = Anthropic::Models::EnforcedSpendLimitReachedErrorDetails

  ErrorDetails = Anthropic::Models::ErrorDetails

  ErrorObject = Anthropic::Models::ErrorObject

  ErrorResponse = Anthropic::Models::ErrorResponse

  ErrorType = Anthropic::Models::ErrorType

  FileDeleteParams = Anthropic::Models::FileDeleteParams

  FileDocumentSource = Anthropic::Models::FileDocumentSource

  FileDownloadParams = Anthropic::Models::FileDownloadParams

  FileExpiredError = Anthropic::Models::FileExpiredError

  FileExpiredErrorDetails = Anthropic::Models::FileExpiredErrorDetails

  FileImageSource = Anthropic::Models::FileImageSource

  FileListParams = Anthropic::Models::FileListParams

  FileMetadata = Anthropic::Models::FileMetadata

  FileNotDownloadableError = Anthropic::Models::FileNotDownloadableError

  FileNotDownloadableErrorDetails = Anthropic::Models::FileNotDownloadableErrorDetails

  FileRetrieveMetadataParams = Anthropic::Models::FileRetrieveMetadataParams

  FileUploadParams = Anthropic::Models::FileUploadParams

  GatewayTimeoutError = Anthropic::Models::GatewayTimeoutError

  GatewayTimeoutErrorObject = Anthropic::Models::GatewayTimeoutErrorObject

  ImageBlockParam = Anthropic::Models::ImageBlockParam

  ImageDimensionsTooLargeError = Anthropic::Models::ImageDimensionsTooLargeError

  ImageDimensionsTooLargeErrorDetails = Anthropic::Models::ImageDimensionsTooLargeErrorDetails

  ImageTransformationsParam = Anthropic::Models::ImageTransformationsParam

  InferenceGeoRequiredError = Anthropic::Models::InferenceGeoRequiredError

  InferenceGeoRequiredErrorDetails = Anthropic::Models::InferenceGeoRequiredErrorDetails

  InputJSONDelta = Anthropic::Models::InputJSONDelta

  InvalidRequestError = Anthropic::Models::InvalidRequestError

  InvalidRequestErrorObject = Anthropic::Models::InvalidRequestErrorObject

  JSONOutputFormat = Anthropic::Models::JSONOutputFormat

  LinkedBillingRequiredError = Anthropic::Models::LinkedBillingRequiredError

  LinkedBillingRequiredErrorDetails = Anthropic::Models::LinkedBillingRequiredErrorDetails

  LinkedOrganizationBillingUnavailableError = Anthropic::Models::LinkedOrganizationBillingUnavailableError

  LinkedOrganizationBillingUnavailableErrorDetails =
    Anthropic::Models::LinkedOrganizationBillingUnavailableErrorDetails

  LinkedOrganizationSpendLimitReachedError = Anthropic::Models::LinkedOrganizationSpendLimitReachedError

  LinkedOrganizationSpendLimitReachedErrorDetails =
    Anthropic::Models::LinkedOrganizationSpendLimitReachedErrorDetails

  MediaDownloadFailedError = Anthropic::Models::MediaDownloadFailedError

  MediaDownloadFailedErrorDetails = Anthropic::Models::MediaDownloadFailedErrorDetails

  MediaProcessingFailedError = Anthropic::Models::MediaProcessingFailedError

  MediaProcessingFailedErrorDetails = Anthropic::Models::MediaProcessingFailedErrorDetails

  MemoryTool20250818 = Anthropic::Models::MemoryTool20250818

  Message = Anthropic::Models::Message

  MessageContentParam = Anthropic::Models::MessageContentParam

  MessageCountTokensParams = Anthropic::Models::MessageCountTokensParams

  MessageCountTokensTool = Anthropic::Models::MessageCountTokensTool

  MessageCreateParams = Anthropic::Models::MessageCreateParams

  MessageCreateParamsContainer = Anthropic::Models::MessageCreateParamsContainer

  MessageDeltaUsage = Anthropic::Models::MessageDeltaUsage

  MessageParam = Anthropic::Models::MessageParam

  Messages = Anthropic::Models::Messages

  MessageTokensCount = Anthropic::Models::MessageTokensCount

  Metadata = Anthropic::Models::Metadata

  Model = Anthropic::Models::Model

  ModelCapabilities = Anthropic::Models::ModelCapabilities

  ModelInfo = Anthropic::Models::ModelInfo

  ModelLine = Anthropic::Models::ModelLine

  ModelListParams = Anthropic::Models::ModelListParams

  ModelRetrieveParams = Anthropic::Models::ModelRetrieveParams

  NotFoundError = Anthropic::Models::NotFoundError

  NotFoundErrorObject = Anthropic::Models::NotFoundErrorObject

  Organization = Anthropic::Models::Organization

  OrganizationInfo = Anthropic::Models::OrganizationInfo

  OrganizationMediaURLsDisabledError = Anthropic::Models::OrganizationMediaURLsDisabledError

  OrganizationMediaURLsDisabledErrorDetails = Anthropic::Models::OrganizationMediaURLsDisabledErrorDetails

  OrganizationOnHoldError = Anthropic::Models::OrganizationOnHoldError

  OrganizationOnHoldErrorDetails = Anthropic::Models::OrganizationOnHoldErrorDetails

  OrganizationRetrieveParams = Anthropic::Models::OrganizationRetrieveParams

  OrganizationRole = Anthropic::Models::OrganizationRole

  OrganizationTypeNotSupportedError = Anthropic::Models::OrganizationTypeNotSupportedError

  OrganizationTypeNotSupportedErrorDetails = Anthropic::Models::OrganizationTypeNotSupportedErrorDetails

  OrganizationURLFetchDisabledError = Anthropic::Models::OrganizationURLFetchDisabledError

  OrganizationURLFetchDisabledErrorDetails = Anthropic::Models::OrganizationURLFetchDisabledErrorDetails

  OrgMemberLimitExceededError = Anthropic::Models::OrgMemberLimitExceededError

  OrgMemberLimitExceededErrorDetails = Anthropic::Models::OrgMemberLimitExceededErrorDetails

  OutputConfig = Anthropic::Models::OutputConfig

  OutputTokensDetails = Anthropic::Models::OutputTokensDetails

  OverloadedError = Anthropic::Models::OverloadedError

  OverloadedErrorObject = Anthropic::Models::OverloadedErrorObject

  ParentOrganizationRequiredError = Anthropic::Models::ParentOrganizationRequiredError

  ParentOrganizationRequiredErrorDetails = Anthropic::Models::ParentOrganizationRequiredErrorDetails

  PermissionError = Anthropic::Models::PermissionError

  PermissionErrorObject = Anthropic::Models::PermissionErrorObject

  PlainTextSource = Anthropic::Models::PlainTextSource

  RampLimitExceededError = Anthropic::Models::RampLimitExceededError

  RampLimitExceededErrorDetails = Anthropic::Models::RampLimitExceededErrorDetails

  RateLimitError = Anthropic::Models::RateLimitError

  RateLimitErrorObject = Anthropic::Models::RateLimitErrorObject

  RawContentBlockDelta = Anthropic::Models::RawContentBlockDelta

  RawContentBlockDeltaEvent = Anthropic::Models::RawContentBlockDeltaEvent

  RawContentBlockStartEvent = Anthropic::Models::RawContentBlockStartEvent

  RawContentBlockStopEvent = Anthropic::Models::RawContentBlockStopEvent

  RawMessageDeltaEvent = Anthropic::Models::RawMessageDeltaEvent

  RawMessageStartEvent = Anthropic::Models::RawMessageStartEvent

  RawMessageStopEvent = Anthropic::Models::RawMessageStopEvent

  RawMessageStreamEvent = Anthropic::Models::RawMessageStreamEvent

  RBACRoleNotFoundError = Anthropic::Models::RBACRoleNotFoundError

  RBACRoleNotFoundErrorDetails = Anthropic::Models::RBACRoleNotFoundErrorDetails

  RedactedThinkingBlock = Anthropic::Models::RedactedThinkingBlock

  RedactedThinkingBlockParam = Anthropic::Models::RedactedThinkingBlockParam

  RefusalStopDetails = Anthropic::Models::RefusalStopDetails

  RequestBodyEncodingInvalidError = Anthropic::Models::RequestBodyEncodingInvalidError

  RequestBodyEncodingInvalidErrorDetails = Anthropic::Models::RequestBodyEncodingInvalidErrorDetails

  RequestBodyEncodingUnsupportedError = Anthropic::Models::RequestBodyEncodingUnsupportedError

  RequestBodyEncodingUnsupportedErrorDetails = Anthropic::Models::RequestBodyEncodingUnsupportedErrorDetails

  RequestBodyTooLargeAfterDecodingError = Anthropic::Models::RequestBodyTooLargeAfterDecodingError

  RequestBodyTooLargeAfterDecodingErrorDetails =
    Anthropic::Models::RequestBodyTooLargeAfterDecodingErrorDetails

  RequestJSONValuesLimitExceededError = Anthropic::Models::RequestJSONValuesLimitExceededError

  RequestJSONValuesLimitExceededErrorDetails = Anthropic::Models::RequestJSONValuesLimitExceededErrorDetails

  SandboxEgressRestrictedError = Anthropic::Models::SandboxEgressRestrictedError

  SandboxEgressRestrictedErrorDetails = Anthropic::Models::SandboxEgressRestrictedErrorDetails

  SchemaCompilationRateLimitExceededError = Anthropic::Models::SchemaCompilationRateLimitExceededError

  SchemaCompilationRateLimitExceededErrorDetails =
    Anthropic::Models::SchemaCompilationRateLimitExceededErrorDetails

  SearchResultBlockParam = Anthropic::Models::SearchResultBlockParam

  ServerToolCaller = Anthropic::Models::ServerToolCaller

  ServerToolCaller20260120 = Anthropic::Models::ServerToolCaller20260120

  ServerToolsCapability = Anthropic::Models::ServerToolsCapability

  ServerToolUsage = Anthropic::Models::ServerToolUsage

  ServerToolUseBlock = Anthropic::Models::ServerToolUseBlock

  ServerToolUseBlockParam = Anthropic::Models::ServerToolUseBlockParam

  SignatureDelta = Anthropic::Models::SignatureDelta

  Skill = Anthropic::Models::Skill

  SkillCreateParams = Anthropic::Models::SkillCreateParams

  SkillDeleteParams = Anthropic::Models::SkillDeleteParams

  SkillListParams = Anthropic::Models::SkillListParams

  SkillNameTakenError = Anthropic::Models::SkillNameTakenError

  SkillNameTakenErrorDetails = Anthropic::Models::SkillNameTakenErrorDetails

  SkillParams = Anthropic::Models::SkillParams

  SkillReadBlockedUndecryptableError = Anthropic::Models::SkillReadBlockedUndecryptableError

  SkillReadBlockedUndecryptableErrorDetails = Anthropic::Models::SkillReadBlockedUndecryptableErrorDetails

  SkillRetrieveParams = Anthropic::Models::SkillRetrieveParams

  Skills = Anthropic::Models::Skills

  SkillSource = Anthropic::Models::SkillSource

  StopReason = Anthropic::Models::StopReason

  StorageNotReadyError = Anthropic::Models::StorageNotReadyError

  StorageNotReadyErrorDetails = Anthropic::Models::StorageNotReadyErrorDetails

  StorageQuotaExceededError = Anthropic::Models::StorageQuotaExceededError

  StorageQuotaExceededErrorDetails = Anthropic::Models::StorageQuotaExceededErrorDetails

  SystemMessageParam = Anthropic::Models::SystemMessageParam

  TextBlock = Anthropic::Models::TextBlock

  TextBlockParam = Anthropic::Models::TextBlockParam

  TextCitation = Anthropic::Models::TextCitation

  TextCitationParam = Anthropic::Models::TextCitationParam

  TextDelta = Anthropic::Models::TextDelta

  TextEditorCodeExecutionCreateResultBlock = Anthropic::Models::TextEditorCodeExecutionCreateResultBlock

  TextEditorCodeExecutionCreateResultBlockParam =
    Anthropic::Models::TextEditorCodeExecutionCreateResultBlockParam

  TextEditorCodeExecutionStrReplaceResultBlock =
    Anthropic::Models::TextEditorCodeExecutionStrReplaceResultBlock

  TextEditorCodeExecutionStrReplaceResultBlockParam =
    Anthropic::Models::TextEditorCodeExecutionStrReplaceResultBlockParam

  TextEditorCodeExecutionToolResultBlock = Anthropic::Models::TextEditorCodeExecutionToolResultBlock

  TextEditorCodeExecutionToolResultBlockParam = Anthropic::Models::TextEditorCodeExecutionToolResultBlockParam

  TextEditorCodeExecutionToolResultError = Anthropic::Models::TextEditorCodeExecutionToolResultError

  TextEditorCodeExecutionToolResultErrorCode = Anthropic::Models::TextEditorCodeExecutionToolResultErrorCode

  TextEditorCodeExecutionToolResultErrorObject =
    Anthropic::Models::TextEditorCodeExecutionToolResultErrorObject

  TextEditorCodeExecutionToolResultErrorParam = Anthropic::Models::TextEditorCodeExecutionToolResultErrorParam

  TextEditorCodeExecutionViewResultBlock = Anthropic::Models::TextEditorCodeExecutionViewResultBlock

  TextEditorCodeExecutionViewResultBlockParam = Anthropic::Models::TextEditorCodeExecutionViewResultBlockParam

  ThinkingBlock = Anthropic::Models::ThinkingBlock

  ThinkingBlockParam = Anthropic::Models::ThinkingBlockParam

  ThinkingCapability = Anthropic::Models::ThinkingCapability

  ThinkingConfigAdaptive = Anthropic::Models::ThinkingConfigAdaptive

  ThinkingConfigBetweenTools = Anthropic::Models::ThinkingConfigBetweenTools

  ThinkingConfigDisabled = Anthropic::Models::ThinkingConfigDisabled

  ThinkingConfigEnabled = Anthropic::Models::ThinkingConfigEnabled

  ThinkingConfigParam = Anthropic::Models::ThinkingConfigParam

  ThinkingDelta = Anthropic::Models::ThinkingDelta

  ThinkingTypes = Anthropic::Models::ThinkingTypes

  ThreadAlreadyContinuedError = Anthropic::Models::ThreadAlreadyContinuedError

  ThreadAlreadyContinuedErrorDetails = Anthropic::Models::ThreadAlreadyContinuedErrorDetails

  ThreadContinueInFlightError = Anthropic::Models::ThreadContinueInFlightError

  ThreadContinueInFlightErrorDetails = Anthropic::Models::ThreadContinueInFlightErrorDetails

  ThreadFingerprintMismatchError = Anthropic::Models::ThreadFingerprintMismatchError

  ThreadFingerprintMismatchErrorDetails = Anthropic::Models::ThreadFingerprintMismatchErrorDetails

  ThreadNotFoundError = Anthropic::Models::ThreadNotFoundError

  ThreadNotFoundErrorDetails = Anthropic::Models::ThreadNotFoundErrorDetails

  ThreadUnsupportedFeatureName = Anthropic::Models::ThreadUnsupportedFeatureName

  ThreadUnsupportedRequestError = Anthropic::Models::ThreadUnsupportedRequestError

  ThreadUnsupportedRequestErrorDetails = Anthropic::Models::ThreadUnsupportedRequestErrorDetails

  Tool = Anthropic::Models::Tool

  ToolBash20250124 = Anthropic::Models::ToolBash20250124

  ToolChoice = Anthropic::Models::ToolChoice

  ToolChoiceAny = Anthropic::Models::ToolChoiceAny

  ToolChoiceAuto = Anthropic::Models::ToolChoiceAuto

  ToolChoiceNone = Anthropic::Models::ToolChoiceNone

  ToolChoiceTool = Anthropic::Models::ToolChoiceTool

  ToolNameConflictError = Anthropic::Models::ToolNameConflictError

  ToolNameConflictErrorDetails = Anthropic::Models::ToolNameConflictErrorDetails

  ToolReferenceBlock = Anthropic::Models::ToolReferenceBlock

  ToolReferenceBlockParam = Anthropic::Models::ToolReferenceBlockParam

  ToolReferenceUnresolvedError = Anthropic::Models::ToolReferenceUnresolvedError

  ToolReferenceUnresolvedErrorDetails = Anthropic::Models::ToolReferenceUnresolvedErrorDetails

  ToolResultBlockParam = Anthropic::Models::ToolResultBlockParam

  ToolSearchToolBm25_20251119 = Anthropic::Models::ToolSearchToolBm25_20251119

  ToolSearchToolRegex20251119 = Anthropic::Models::ToolSearchToolRegex20251119

  ToolSearchToolResultBlock = Anthropic::Models::ToolSearchToolResultBlock

  ToolSearchToolResultBlockParam = Anthropic::Models::ToolSearchToolResultBlockParam

  ToolSearchToolResultError = Anthropic::Models::ToolSearchToolResultError

  ToolSearchToolResultErrorCode = Anthropic::Models::ToolSearchToolResultErrorCode

  ToolSearchToolResultErrorObject = Anthropic::Models::ToolSearchToolResultErrorObject

  ToolSearchToolResultErrorParam = Anthropic::Models::ToolSearchToolResultErrorParam

  ToolSearchToolSearchResultBlock = Anthropic::Models::ToolSearchToolSearchResultBlock

  ToolSearchToolSearchResultBlockParam = Anthropic::Models::ToolSearchToolSearchResultBlockParam

  ToolsetToolUseBlock = Anthropic::Models::ToolsetToolUseBlock

  ToolTextEditor20250124 = Anthropic::Models::ToolTextEditor20250124

  ToolTextEditor20250429 = Anthropic::Models::ToolTextEditor20250429

  ToolTextEditor20250728 = Anthropic::Models::ToolTextEditor20250728

  ToolUnion = Anthropic::Models::ToolUnion

  ToolUseBlock = Anthropic::Models::ToolUseBlock

  ToolUseBlockParam = Anthropic::Models::ToolUseBlockParam

  ToolUseCaller = Anthropic::Models::ToolUseCaller

  UnsupportedCharsetError = Anthropic::Models::UnsupportedCharsetError

  UnsupportedCharsetErrorDetails = Anthropic::Models::UnsupportedCharsetErrorDetails

  URLImageSource = Anthropic::Models::URLImageSource

  URLPDFSource = Anthropic::Models::URLPDFSource

  Usage = Anthropic::Models::Usage

  UserLocation = Anthropic::Models::UserLocation

  UserMessageParam = Anthropic::Models::UserMessageParam

  UserProfile = Anthropic::Models::UserProfile

  UserProfileAccessType = Anthropic::Models::UserProfileAccessType

  UserProfileBillingNotAuthorizedError = Anthropic::Models::UserProfileBillingNotAuthorizedError

  UserProfileBillingNotAuthorizedErrorDetails = Anthropic::Models::UserProfileBillingNotAuthorizedErrorDetails

  UserProfileCreateParams = Anthropic::Models::UserProfileCreateParams

  UserProfileCyberProgram = Anthropic::Models::UserProfileCyberProgram

  UserProfileCyberRequirements = Anthropic::Models::UserProfileCyberRequirements

  UserProfileCyberTier = Anthropic::Models::UserProfileCyberTier

  UserProfileDeleteParams = Anthropic::Models::UserProfileDeleteParams

  UserProfileEfsFeature = Anthropic::Models::UserProfileEfsFeature

  UserProfileEfsProgram = Anthropic::Models::UserProfileEfsProgram

  UserProfileEnforcementAction = Anthropic::Models::UserProfileEnforcementAction

  UserProfileEnforcementActionBan = Anthropic::Models::UserProfileEnforcementActionBan

  UserProfileEnforcementActionNextStep = Anthropic::Models::UserProfileEnforcementActionNextStep

  UserProfileEnforcementActionReason = Anthropic::Models::UserProfileEnforcementActionReason

  UserProfileEnforcementActionRestriction = Anthropic::Models::UserProfileEnforcementActionRestriction

  UserProfileEnforcementStatus = Anthropic::Models::UserProfileEnforcementStatus

  UserProfileExternalUserAccountStatus = Anthropic::Models::UserProfileExternalUserAccountStatus

  UserProfileExternalUserDetails = Anthropic::Models::UserProfileExternalUserDetails

  UserProfileExternalUserDetailsParams = Anthropic::Models::UserProfileExternalUserDetailsParams

  UserProfileExternalUserEntityType = Anthropic::Models::UserProfileExternalUserEntityType

  UserProfileListOrder = Anthropic::Models::UserProfileListOrder

  UserProfileListOrderBy = Anthropic::Models::UserProfileListOrderBy

  UserProfileListParams = Anthropic::Models::UserProfileListParams

  UserProfileNotBillableError = Anthropic::Models::UserProfileNotBillableError

  UserProfileNotBillableErrorDetails = Anthropic::Models::UserProfileNotBillableErrorDetails

  UserProfileNotFoundError = Anthropic::Models::UserProfileNotFoundError

  UserProfileNotFoundErrorDetails = Anthropic::Models::UserProfileNotFoundErrorDetails

  UserProfilePrograms = Anthropic::Models::UserProfilePrograms

  UserProfileProgramStatus = Anthropic::Models::UserProfileProgramStatus

  UserProfileRequiredError = Anthropic::Models::UserProfileRequiredError

  UserProfileRequiredErrorDetails = Anthropic::Models::UserProfileRequiredErrorDetails

  UserProfileRetrieveParams = Anthropic::Models::UserProfileRetrieveParams

  UserProfiles = Anthropic::Models::UserProfiles

  UserProfileUpdateParams = Anthropic::Models::UserProfileUpdateParams

  WaitTool20261101 = Anthropic::Models::WaitTool20261101

  WebFetchBlock = Anthropic::Models::WebFetchBlock

  WebFetchBlockParam = Anthropic::Models::WebFetchBlockParam

  WebFetchTool20250910 = Anthropic::Models::WebFetchTool20250910

  WebFetchTool20260209 = Anthropic::Models::WebFetchTool20260209

  WebFetchTool20260309 = Anthropic::Models::WebFetchTool20260309

  WebFetchTool20260318 = Anthropic::Models::WebFetchTool20260318

  WebFetchToolResultBlock = Anthropic::Models::WebFetchToolResultBlock

  WebFetchToolResultBlockParam = Anthropic::Models::WebFetchToolResultBlockParam

  WebFetchToolResultErrorBlock = Anthropic::Models::WebFetchToolResultErrorBlock

  WebFetchToolResultErrorBlockParam = Anthropic::Models::WebFetchToolResultErrorBlockParam

  WebFetchToolResultErrorCode = Anthropic::Models::WebFetchToolResultErrorCode

  WebFetchURLSourceAll = Anthropic::Models::WebFetchURLSourceAll

  WebFetchURLSourceExcept = Anthropic::Models::WebFetchURLSourceExcept

  WebFetchURLSourceNone = Anthropic::Models::WebFetchURLSourceNone

  WebFetchURLSourceOnly = Anthropic::Models::WebFetchURLSourceOnly

  WebFetchURLSources = Anthropic::Models::WebFetchURLSources

  WebFetchURLSourceToolReference = Anthropic::Models::WebFetchURLSourceToolReference

  WebSearchResultBlock = Anthropic::Models::WebSearchResultBlock

  WebSearchResultBlockParam = Anthropic::Models::WebSearchResultBlockParam

  WebSearchTool20250305 = Anthropic::Models::WebSearchTool20250305

  WebSearchTool20260209 = Anthropic::Models::WebSearchTool20260209

  WebSearchTool20260318 = Anthropic::Models::WebSearchTool20260318

  WebSearchToolRequestError = Anthropic::Models::WebSearchToolRequestError

  WebSearchToolRequestErrorObject = Anthropic::Models::WebSearchToolRequestErrorObject

  WebSearchToolResultBlock = Anthropic::Models::WebSearchToolResultBlock

  WebSearchToolResultBlockContent = Anthropic::Models::WebSearchToolResultBlockContent

  WebSearchToolResultBlockParam = Anthropic::Models::WebSearchToolResultBlockParam

  WebSearchToolResultBlockParamContent = Anthropic::Models::WebSearchToolResultBlockParamContent

  WebSearchToolResultError = Anthropic::Models::WebSearchToolResultError

  WebSearchToolResultErrorCode = Anthropic::Models::WebSearchToolResultErrorCode

  WebSearchToolResultErrorObject = Anthropic::Models::WebSearchToolResultErrorObject

  WorkspaceHumanReviewDisabledError = Anthropic::Models::WorkspaceHumanReviewDisabledError

  WorkspaceHumanReviewDisabledErrorDetails = Anthropic::Models::WorkspaceHumanReviewDisabledErrorDetails
end
