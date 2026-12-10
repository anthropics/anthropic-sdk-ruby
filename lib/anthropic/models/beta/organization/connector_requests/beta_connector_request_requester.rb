# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ConnectorRequests
          # @see Anthropic::Resources::Beta::Organization::ConnectorRequests::Requesters#list
          class BetaConnectorRequestRequester < Anthropic::Internal::Type::BaseModel
            # @!attribute actor
            #   The member who asked, as a `user_actor`.
            #
            #   @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor]
            required :actor,
                     union: -> {
                       Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor
                     }

            # @!attribute created_at
            #   RFC 3339 datetime string: when the member asked.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute directory_connector_id
            #   The Connector Request this entry belongs to: the directory connector's ID
            #   (prefixed `mcpd_`).
            #
            #   @return [String]
            required :directory_connector_id, String

            # @!attribute resolution_id
            #   Identifies the decision that answered this request (prefixed `rsln_`), as on a
            #   Connector Request's `resolution_id`, and null in the same cases.
            #
            #   @return [String, nil]
            required :resolution_id, String, nil?: true

            # @!attribute resolved_at
            #   RFC 3339 datetime string: when this request was decided; null while `pending`.
            #
            #   @return [Time, nil]
            required :resolved_at, Time, nil?: true

            # @!attribute resolved_by
            #   Who decided this request, as on a Connector Request's `resolved_by`, and null in
            #   the same cases.
            #
            #   @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil]
            required :resolved_by,
                     union: -> { Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy },
                     nil?: true

            # @!attribute status
            #   `pending` until this request is decided, then `approved` or `denied`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus]
            required :status, enum: -> { Anthropic::Beta::Organization::BetaConnectorRequestStatus }

            # @!attribute type
            #   Object type. Always `connector_request_requester`.
            #
            #   @return [Symbol, :connector_request_requester]
            required :type, const: :connector_request_requester

            # @!method initialize(actor:, created_at:, directory_connector_id:, resolution_id:, resolved_at:, resolved_by:, status:, type: :connector_request_requester)
            #   One member's request for the connector, listed under its Connector Request. A
            #   member who asked again after a decision appears once per request. It has no ID.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester}
            #   for more details.
            #
            #   @param actor [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor] The member who asked, as a `user_actor`.
            #
            #   @param created_at [Time] RFC 3339 datetime string: when the member asked.
            #
            #   @param directory_connector_id [String] The Connector Request this entry belongs to: the directory connector's ID (prefi
            #
            #   @param resolution_id [String, nil] Identifies the decision that answered this request (prefixed `rsln_`), as on a C
            #
            #   @param resolved_at [Time, nil] RFC 3339 datetime string: when this request was decided; null while `pending`.
            #
            #   @param resolved_by [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil] Who decided this request, as on a Connector Request's `resolved_by`, and null in
            #
            #   @param status [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus] `pending` until this request is decided, then `approved` or `denied`.
            #
            #   @param type [Symbol, :connector_request_requester] Object type. Always `connector_request_requester`.

            # The member who asked, as a `user_actor`.
            #
            # @see Anthropic::Models::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester#actor
            module Actor
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # A member of the organization, by identity only: their user ID, name and
              # email address.
              variant :user_actor, -> { Anthropic::Beta::Organization::BetaConnectorUserActor }

              # The Admin API key that acted, identified by its ID.
              variant :api_actor, -> { Anthropic::Beta::Organization::BetaConnectorAPIActor }

              module Type
                extend Anthropic::Internal::Type::Enum

                USER_ACTOR = :user_actor
                API_ACTOR = :api_actor

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String, nil] :email_address The member's email address; null if the account was deleted.
              #
              #   @option args [String, nil] :name The member's full name; null if not set or the account was deleted.
              #
              #   @option args [String] :user_id Tagged ID of the user (`user_` prefix).
              #
              #   @option args [String] :api_key_id Tagged ID of the API key (`apikey_` prefix).
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor]
              def self.new(type:, **args)
                case type.to_sym
                when :user_actor
                  Anthropic::Beta::Organization::BetaConnectorUserActor.new(**args)
                when :api_actor
                  Anthropic::Beta::Organization::BetaConnectorAPIActor.new(**args)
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
