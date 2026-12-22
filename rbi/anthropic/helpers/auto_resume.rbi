# typed: strong

module Anthropic
  # Describes a turn that stopped early, for `should_resume` to decide whether to
  # resume it.
  class BetaAutoResumeContext
    # The turn so far, with its `stop_reason` and `usage`.
    sig { returns(Anthropic::Beta::BetaMessage) }
    attr_reader :message

    # The request that started the turn.
    sig { returns(Anthropic::APIRequest) }
    attr_reader :request

    # The `request-id` of the last response.
    sig { returns(T.nilable(String)) }
    attr_reader :request_id

    # How many times the turn was resumed after each stop reason. The current stop
    # reason always has a key.
    sig { returns(T::Hash[T.any(Symbol, String), Integer]) }
    attr_reader :resumes_taken

    sig do
      params(
        message: Anthropic::Beta::BetaMessage,
        request: Anthropic::APIRequest,
        request_id: T.nilable(String),
        resumes_taken: T::Hash[T.any(Symbol, String), Integer]
      ).void
    end
    def initialize(message:, request:, request_id:, resumes_taken:)
    end
  end

  # Finishes turns that stop early, so that one call returns the whole turn. See
  # {BetaAutoResumeMiddleware} in the gem source for the full contract.
  #
  # List this middleware first for other middleware to run on each request. A
  # middleware after it that edits the body has to make the same edit each time, or
  # the API can reject the resume.
  class BetaAutoResumeMiddleware
    include Anthropic::Middleware

    sig do
      params(
        # The most times to resume one turn. Required unless you pass `should_resume`.
        max_resumes: T.nilable(Integer),
        # Decides whether to resume a turn that stopped early. Return `true` to resume it,
        # or `false` to get it as it is. Required unless you pass `max_resumes`.
        should_resume:
          T.nilable(
            T
              .proc
              .params(context: Anthropic::BetaAutoResumeContext)
              .returns(T::Boolean)
          )
      ).void
    end
    def initialize(max_resumes: nil, should_resume: nil)
    end

    sig do
      override
        .params(
          request: Anthropic::APIRequest,
          nxt:
            T
              .proc
              .params(req: Anthropic::APIRequest)
              .returns(Anthropic::APIResponse)
        )
        .returns(Anthropic::APIResponse)
    end
    def call(request, nxt)
    end
  end
end
