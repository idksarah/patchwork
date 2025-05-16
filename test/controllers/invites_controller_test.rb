require "test_helper"

class InvitesControllerTest < ActionDispatch::IntegrationTest
  test "should get accept" do
    get invites_accept_url
    assert_response :success
  end
end
