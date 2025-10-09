class Match < ApplicationRecord
  belongs_to :winner, class_name: 'Player'
  belongs_to :loser, class_name: 'Player'

  validates :winner_id, :loser_id, presence: true
  validate :players_cannot_be_same

  after_create :update_players_stats

  private

  def players_cannot_be_same
    if winner_id == loser_id
      errors.add(:base, "Winner and loser cannot be the same player.")
    end
  end

  def update_players_stats
    winner.refresh_stats
    loser.refresh_stats
  end
end
