class PredictionsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Returns history of all predictions submitted by this specific user
    @predictions = current_user.predictions.includes(match: [:home_team, :away_team]).order('matches.start_time DESC')
  end

  def create
    @match = Match.find(prediction_params[:match_id])

    # Dynamic Mutation Guard: Check if a prediction already exists to update it rather than duplicate it
    @prediction = current_user.predictions.find_or_initialize_by(match: @match)
    @prediction.assign_attributes(prediction_params)

    if @prediction.save
      redirect_to matches_path, notice: "Prediction saved successfully."
    else
      redirect_to matches_path, alert: @prediction.errors.full_messages.to_sentence
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to matches_path, alert: "Invalid Match selection."
  end

  private

  def prediction_params
    params.require(:prediction).permit(:match_id, :predicted_home_score, :predicted_away_score)
  end
end