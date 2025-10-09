class Player < ApplicationRecord
  has_many :won_matches, class_name: 'Match', foreign_key: 'winner_id', dependent: :destroy
  has_many :lost_matches, class_name: 'Match', foreign_key: 'loser_id', dependent: :destroy

  validates :name, presence: true, uniqueness: true

  def refresh_stats
    update(
      wins: won_matches.count,
      losses: lost_matches.count
    )
  end
end
