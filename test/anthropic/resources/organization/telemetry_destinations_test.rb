# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Organization::TelemetryDestinationsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.organization.telemetry_destinations.create(
        endpoint_url: "https://gateway.example.com",
        workspaces: {type: :all}
      )

    assert_pattern do
      response => Anthropic::Organization::TelemetryDestination
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        delivery_health: Anthropic::Organization::TelemetryDestinationDeliveryHealth,
        display_name: String | nil,
        endpoint_url: String,
        header_names: ^(Anthropic::Internal::Type::ArrayOf[String]),
        state: Anthropic::Organization::TelemetryDestinationState,
        traces: Anthropic::Organization::TelemetryDestinationTraces,
        type: Symbol,
        updated_at: Time,
        workspaces: Anthropic::Organization::TelemetryDestinationWorkspaces
      }
    end
  end

  def test_retrieve
    response = @anthropic.organization.telemetry_destinations.retrieve("destination_id")

    assert_pattern do
      response => Anthropic::Organization::TelemetryDestination
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        delivery_health: Anthropic::Organization::TelemetryDestinationDeliveryHealth,
        display_name: String | nil,
        endpoint_url: String,
        header_names: ^(Anthropic::Internal::Type::ArrayOf[String]),
        state: Anthropic::Organization::TelemetryDestinationState,
        traces: Anthropic::Organization::TelemetryDestinationTraces,
        type: Symbol,
        updated_at: Time,
        workspaces: Anthropic::Organization::TelemetryDestinationWorkspaces
      }
    end
  end

  def test_update
    response = @anthropic.organization.telemetry_destinations.update("destination_id")

    assert_pattern do
      response => Anthropic::Organization::TelemetryDestination
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        delivery_health: Anthropic::Organization::TelemetryDestinationDeliveryHealth,
        display_name: String | nil,
        endpoint_url: String,
        header_names: ^(Anthropic::Internal::Type::ArrayOf[String]),
        state: Anthropic::Organization::TelemetryDestinationState,
        traces: Anthropic::Organization::TelemetryDestinationTraces,
        type: Symbol,
        updated_at: Time,
        workspaces: Anthropic::Organization::TelemetryDestinationWorkspaces
      }
    end
  end

  def test_list
    response = @anthropic.organization.telemetry_destinations.list

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Organization::TelemetryDestination
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        delivery_health: Anthropic::Organization::TelemetryDestinationDeliveryHealth,
        display_name: String | nil,
        endpoint_url: String,
        header_names: ^(Anthropic::Internal::Type::ArrayOf[String]),
        state: Anthropic::Organization::TelemetryDestinationState,
        traces: Anthropic::Organization::TelemetryDestinationTraces,
        type: Symbol,
        updated_at: Time,
        workspaces: Anthropic::Organization::TelemetryDestinationWorkspaces
      }
    end
  end

  def test_delete
    response = @anthropic.organization.telemetry_destinations.delete("destination_id")

    assert_pattern do
      response => Anthropic::Organization::DeletedTelemetryDestination
    end

    assert_pattern do
      response => {
        telemetry_destination_id: String,
        type: Symbol
      }
    end
  end

  def test_test_
    response = @anthropic.organization.telemetry_destinations.test_("destination_id")

    assert_pattern do
      response => Anthropic::Organization::TelemetryDestinationTestResponse
    end

    assert_pattern do
      response => {
        result: Anthropic::Organization::TelemetryDestinationTestResult,
        type: Symbol
      }
    end
  end
end
