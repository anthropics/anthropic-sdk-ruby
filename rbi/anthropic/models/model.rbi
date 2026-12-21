# typed: strong

module Anthropic
  module Models
    # The model that will complete your prompt.
    #
    # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
    # details and options.
    module Model
      extend Anthropic::Internal::Type::Union

      Variants = T.type_alias { T.any(Anthropic::Model::TaggedSymbol, String) }

      sig { override.returns(T::Array[Anthropic::Model::Variants]) }
      def self.variants
      end

      TaggedSymbol = T.type_alias { T.all(Symbol, Anthropic::Model) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      # Powerful intelligence for coding, knowledge work, and long-running agents
      CLAUDE_OPUS_5_6 =
        T.let(:"claude-opus-5-6", Anthropic::Model::TaggedSymbol)

      # Efficient model for coding and agents
      CLAUDE_SONNET_5_6 =
        T.let(:"claude-sonnet-5-6", Anthropic::Model::TaggedSymbol)

      # Built for the most ambitious work in coding, enterprise workflows, and the sciences
      CLAUDE_FABLE_5_2 =
        T.let(:"claude-fable-5-2", Anthropic::Model::TaggedSymbol)

      # Built for the most demanding cybersecurity and life sciences research, available through verification programs
      CLAUDE_MYTHOS_5_2 =
        T.let(:"claude-mythos-5-2", Anthropic::Model::TaggedSymbol)

      # Fastest model for high-volume, real-time tasks
      CLAUDE_HAIKU_5_5 =
        T.let(:"claude-haiku-5-5", Anthropic::Model::TaggedSymbol)

      # Efficient model for coding and agents
      CLAUDE_SONNET_5_5 =
        T.let(:"claude-sonnet-5-5", Anthropic::Model::TaggedSymbol)

      # Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows
      CLAUDE_FABLE_5_1 =
        T.let(:"claude-fable-5-1", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for coding, knowledge work, and long-running agents
      CLAUDE_OPUS_5_5 =
        T.let(:"claude-opus-5-5", Anthropic::Model::TaggedSymbol)

      # Our most capable model for cybersecurity and biology research, available through trusted access programs
      CLAUDE_MYTHOS_5_1 =
        T.let(:"claude-mythos-5-1", Anthropic::Model::TaggedSymbol)

      # Efficient model for coding and agents
      CLAUDE_SONNET_5 =
        T.let(:"claude-sonnet-5", Anthropic::Model::TaggedSymbol)

      # Next generation of intelligence for the hardest knowledge work and coding problems
      CLAUDE_FABLE_5 = T.let(:"claude-fable-5", Anthropic::Model::TaggedSymbol)

      # Most capable model for cybersecurity and biology research
      CLAUDE_MYTHOS_5 =
        T.let(:"claude-mythos-5", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      CLAUDE_OPUS_5 = T.let(:"claude-opus-5", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      CLAUDE_OPUS_4_8 =
        T.let(:"claude-opus-4-8", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      CLAUDE_OPUS_4_7 =
        T.let(:"claude-opus-4-7", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      CLAUDE_OPUS_4_6 =
        T.let(:"claude-opus-4-6", Anthropic::Model::TaggedSymbol)

      # Best combination of speed and intelligence
      CLAUDE_SONNET_4_6 =
        T.let(:"claude-sonnet-4-6", Anthropic::Model::TaggedSymbol)

      CLAUDE_HAIKU_4_5 =
        T.let(:"claude-haiku-4-5", Anthropic::Model::TaggedSymbol)

      CLAUDE_HAIKU_4_5_20251001 =
        T.let(:"claude-haiku-4-5-20251001", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      # @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5.
      # Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more
      # information.
      CLAUDE_OPUS_4_5 =
        T.let(:"claude-opus-4-5", Anthropic::Model::TaggedSymbol)

      # Powerful intelligence for long-running agents and coding
      # @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5.
      # Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more
      # information.
      CLAUDE_OPUS_4_5_20251101 =
        T.let(:"claude-opus-4-5-20251101", Anthropic::Model::TaggedSymbol)
    end
  end
end
