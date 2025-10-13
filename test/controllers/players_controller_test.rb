require "test_helper"

class PlayersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get players_url
    assert_response :success
  end

  test "should get new" do
    get new_player_url
    assert_response :success
  end

  test "should get create" do
    get players_url
    assert_response :success
  end

  test "should destroy player" do
    @player = players(:one)
    assert_difference('Player.count', -1) do
      delete player_url(@player)
    end
    assert_redirected_to players_url
  end
end
