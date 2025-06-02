require "test_helper"

class PrizesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get prizes_index_url
    assert_response :success
  end

  test "should get show" do
    get prizes_show_url
    assert_response :success
  end

  test "should get new" do
    get prizes_new_url
    assert_response :success
  end

  test "should get create" do
    get prizes_create_url
    assert_response :success
  end

  test "should get edit" do
    get prizes_edit_url
    assert_response :success
  end

  test "should get update" do
    get prizes_update_url
    assert_response :success
  end

  test "should get destroy" do
    get prizes_destroy_url
    assert_response :success
  end
end
