class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to matches_path, notice: "Match recorded successfully!"
    else
      @players = Player.all
      flash.now[:alert] = "Could not record match."
      render :new
    end
  end
  
  def destroy
    match = Match.find(params[:id])
    match.destroy
    redirect_to matches_path, notice: "Match removed successfully."
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
