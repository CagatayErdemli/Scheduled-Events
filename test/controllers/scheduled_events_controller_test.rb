require "test_helper"

class ScheduledEventsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get scheduled_events_index_url
    assert_response :success
  end

  test "should get new" do
    get scheduled_events_new_url
    assert_response :success
  end
end
