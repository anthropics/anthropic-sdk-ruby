# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsModel = Beta::BetaManagedAgentsModel

    module Beta
      # The model that will power your agent.
      #
      # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
      # details and options.
      module BetaManagedAgentsModel
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol, String)
          end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaManagedAgentsModel::Variants]
          )
        end
        def self.variants
        end

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Beta::BetaManagedAgentsModel)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # Powerful intelligence for coding, knowledge work, and long-running agents
        CLAUDE_OPUS_5_6 =
          T.let(
            :"claude-opus-5-6",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Efficient model for coding and agents
        CLAUDE_SONNET_5_6 =
          T.let(
            :"claude-sonnet-5-6",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Built for the most ambitious work in coding, enterprise workflows, and the sciences
        CLAUDE_FABLE_5_2 =
          T.let(
            :"claude-fable-5-2",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Fastest model for high-volume, real-time tasks
        CLAUDE_HAIKU_5_5 =
          T.let(
            :"claude-haiku-5-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Efficient model for coding and agents
        CLAUDE_SONNET_5_5 =
          T.let(
            :"claude-sonnet-5-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for coding, knowledge work, and long-running agents
        CLAUDE_OPUS_5_5 =
          T.let(
            :"claude-opus-5-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows
        CLAUDE_FABLE_5_1 =
          T.let(
            :"claude-fable-5-1",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Efficient model for coding and agents
        CLAUDE_SONNET_5 =
          T.let(
            :"claude-sonnet-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Next generation of intelligence for the hardest knowledge work and coding problems
        CLAUDE_FABLE_5 =
          T.let(
            :"claude-fable-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        CLAUDE_OPUS_5 =
          T.let(
            :"claude-opus-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        CLAUDE_OPUS_4_8 =
          T.let(
            :"claude-opus-4-8",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        CLAUDE_OPUS_4_7 =
          T.let(
            :"claude-opus-4-7",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        CLAUDE_OPUS_4_6 =
          T.let(
            :"claude-opus-4-6",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Best combination of speed and intelligence
        CLAUDE_SONNET_4_6 =
          T.let(
            :"claude-sonnet-4-6",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        CLAUDE_HAIKU_4_5 =
          T.let(
            :"claude-haiku-4-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        CLAUDE_HAIKU_4_5_20251001 =
          T.let(
            :"claude-haiku-4-5-20251001",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        # @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5.
        # Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more
        # information.
        CLAUDE_OPUS_4_5 =
          T.let(
            :"claude-opus-4-5",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )

        # Powerful intelligence for long-running agents and coding
        # @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5.
        # Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more
        # information.
        CLAUDE_OPUS_4_5_20251101 =
          T.let(
            :"claude-opus-4-5-20251101",
            Anthropic::Beta::BetaManagedAgentsModel::TaggedSymbol
          )
      end
    end
  end
end
