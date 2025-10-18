require "test_helper"

class FeaturesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @feature = features(:one)
  end

  test "should get index" do
    get project_features_url(projects(:one))
    assert_response :success
  end

  test "should get new" do
    get new_project_feature_url(projects(:one))
    assert_response :success
  end

  test "should create feature" do
    assert_difference("Feature.count") do
      post project_features_url(projects(:one)), params: { feature: { name: @feature.name, project_id: @feature.project_id } }
    end

    assert_redirected_to feature_url(Feature.last)
  end

  test "should show feature" do
    get feature_url(@feature)
    assert_response :success
  end

  test "should get edit" do
    get edit_feature_url(@feature)
    assert_response :success
  end

  test "should update feature" do
    patch feature_url(@feature), params: { feature: { name: @feature.name, project_id: @feature.project_id } }
    assert_redirected_to feature_url(@feature)
  end

  test "should destroy feature" do
    assert_difference("Feature.count", -1) do
      delete feature_url(@feature)
    end

    assert_redirected_to project_url(@feature.project)
  end
end
