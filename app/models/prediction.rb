class Prediction < ApplicationRecord
  belongs_to :user
  belongs_to :match

  validates :predicted_home_score, :predicted_away_score, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  validate :match_has_not_started, on: :create
  validate :match_has_not_started, on: :update

  private

  def match_has_not_started
    if match&.started?
      errors.add(:base, "You cannot place or modify predictions once the match has started.")
    end
  end
end
