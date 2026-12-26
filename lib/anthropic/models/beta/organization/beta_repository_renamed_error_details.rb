# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryRenamedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute current_names
          #   Each such entry as sent, mapped to the repository's current entry.
          #
          #   @return [Hash{Symbol=>String}]
          required :current_names, Anthropic::Internal::Type::HashOf[String]

          # @!attribute error_code
          #
          #   @return [Symbol, :repository_renamed]
          required :error_code, const: :repository_renamed

          # @!method initialize(current_names:, error_code: :repository_renamed)
          #   An added entry is a former name of a repository that is available to the
          #   organization.
          #
          #   @param current_names [Hash{Symbol=>String}] Each such entry as sent, mapped to the repository's current entry.
          #
          #   @param error_code [Symbol, :repository_renamed]
        end
      end
    end
  end
end
