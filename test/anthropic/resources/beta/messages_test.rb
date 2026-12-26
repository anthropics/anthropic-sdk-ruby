# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::MessagesTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.messages.create(
        max_tokens: 1024,
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaMessage
    end

    assert_pattern do
      response => {
        id: String,
        container: Anthropic::Beta::BetaContainer | nil,
        content: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaContentBlock]),
        context_management: Anthropic::Beta::BetaContextManagementResponse | nil,
        diagnostics: Anthropic::Beta::BetaDiagnostics | nil,
        model: Anthropic::Model,
        role: Symbol,
        stop_details: Anthropic::Beta::BetaStopDetails | nil,
        stop_reason: Anthropic::Beta::BetaStopReason | nil,
        stop_sequence: String | nil,
        type: Symbol,
        usage: Anthropic::Beta::BetaUsage,
        incomplete_content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaIncompleteContentBlock
        ]) | nil,
        input_transformations: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaInputTransformation
        ]) | nil
      }
    end
  end

  def test_count_tokens_required_params
    response =
      @anthropic.beta.messages.count_tokens(
        messages: [{content: "Hello, world", role: :user}],
        model: Anthropic::Model::CLAUDE_OPUS_5_5,
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaMessageTokensCount
    end

    assert_pattern do
      response => {
        context_management: Anthropic::Beta::BetaCountTokensContextManagementResponse | nil,
        input_tokens: Integer
      }
    end
  end
end
