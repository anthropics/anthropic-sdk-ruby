# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Publicly documented product surfaces. `claude_tag` is Claude Tag, the Claude
        # product in Slack. `chat_cowork_unified` is Chat and Cowork unified, Cowork's
        # features inside claude.ai chat: chat and Cowork usage by a member who has it
        # turned on is reported under this value instead of `chat` or `cowork`. It is
        # accepted as a filter only where Chat and Cowork unified is available.
        # `claude_meetings` is work that Claude Meetings runs for the organization rather
        # than for a user account. Some of that work is reported under `claude_code`
        # instead, including work from before the organization's reports began to show
        # `claude_meetings`. Other Claude Meetings usage, such as Claude using a member's
        # connectors in a meeting, is reported as a member's own usage and not under
        # `claude_meetings`. `science` is Claude Science. Use of the Claude Science plugin
        # in chat and Cowork can be reported under `chat`, `cowork`, or
        # `chat_cowork_unified` instead.
        module BetaAnalyticsUsageCostProductFilter
          extend Anthropic::Internal::Type::Enum

          CHAT = :chat
          CHAT_COWORK_UNIFIED = :chat_cowork_unified
          CLAUDE_CODE = :claude_code
          CLAUDE_CONSOLE = :claude_console
          CLAUDE_DESIGN = :claude_design
          CLAUDE_IN_CHROME = :claude_in_chrome
          CLAUDE_MEETINGS = :claude_meetings
          CLAUDE_TAG = :claude_tag
          COWORK = :cowork
          MANAGED_AGENTS_API = :managed_agents_api
          MESSAGE_BATCHES_API = :message_batches_api
          MESSAGES_API = :messages_api
          OFFICE_AGENT = :office_agent
          SCIENCE = :science

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
