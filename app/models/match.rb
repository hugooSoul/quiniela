class Match < ApplicationRecord
  belongs_to :tournament
  belongs_to :home_team, class_name: 'Team', foreign_key: 'home_team_id'
  belongs_to :away_team, class_name: 'Team', foreign_key: 'away_team_id'
  
  has_many :predictions, dependent: :destroy

  validates :start_time, presence: true

  def started?
    start_time <= Time.current
  end
end
