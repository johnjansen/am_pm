require "test_helper"

class ScenariosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @scenario = scenarios(:one)
  end

  test "should get index" do
    get feature_scenarios_url(features(:one))
    assert_response :success
  end

  test "should get new" do
    get new_feature_scenario_url(features(:one))
    assert_response :success
  end

  test "should create scenario" do
    assert_difference("Scenario.count") do
      post feature_scenarios_url(features(:one)), params: { scenario: { feature_id: @scenario.feature_id, name: @scenario.name } }
    end

    assert_redirected_to scenario_url(Scenario.last)
  end

  test "should show scenario" do
    get scenario_url(@scenario)
    assert_response :success
  end

  test "should get edit" do
    get edit_scenario_url(@scenario)
    assert_response :success
  end

  test "should update scenario" do
    patch scenario_url(@scenario), params: { scenario: { feature_id: @scenario.feature_id, name: @scenario.name } }
    assert_redirected_to scenario_url(@scenario)
  end

  test "should destroy scenario" do
    assert_difference("Scenario.count", -1) do
      delete scenario_url(@scenario)
    end

    assert_redirected_to feature_url(@scenario.feature)
  end
end
