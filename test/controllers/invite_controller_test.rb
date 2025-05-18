require "test_helper"

class InviteControllerTest < ActionDispatch::IntegrationTest
  test "should get accept" do
    get invite_accept_url
    assert_response :success
  end
end
