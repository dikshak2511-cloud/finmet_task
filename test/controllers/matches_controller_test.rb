require "test_helper"

class MatchesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @winner = Player.create!(name: "Winner")
    @loser  = Player.create!(name: "Loser")
    @match  = Match.create!(winner: @winner, loser: @loser)
  end

  test "should get index" do
    get matches_url
    assert_response :success
  end

  test "should get new" do
    get new_match_url
    assert_response :success
  end

  test "should create match" do
    assert_difference('Match.count', 1) do
      post matches_url, params: {
        match: { winner_id: @winner.id, loser_id: @loser.id }
      }
    end
    assert_redirected_to matches_url
  end

  test "should destroy match" do
    assert_difference('Match.count', -1) do
      delete match_url(@match)
    end
    assert_redirected_to matches_url
  end
end