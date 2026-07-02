class MatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_match, only: [:show]

  def index
    @matches = Match.includes(:home_team, :away_team).order(start_time: :asc)
  end

  def show
    # Shows details of a match and all predictions made for it (if the match has started)
    @predictions = @match.predictions.includes(:user) if @match.started?
  end

  def new
    @match = Match.new
    @teams = Team.order(:name)
    @tournaments = Tournament.order(:name)
  end

  def create
    @match = Match.new(match_params)
    @teams = Team.order(:name)
    @tournaments = Tournament.order(:name)

    # Edge Case Guard: Identical Teams
    if @match.home_team_id == @match.away_team_id
      flash.now[:alert] = "A team cannot play against itself."
      render :new, status: :unprocessable_entity
      return
    end

    # Edge Case Guard: Past Scheduling
    if @match.start_time.present? && @match.start_time < Time.current
      flash.now[:alert] = "Cannot create a match scheduled in the past."
      render :new, status: :unprocessable_entity
      return
    end

    if @match.save
      redirect_to matches_path, notice: "Match created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_match
    @match = Match.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to matches_path, alert: "The match you are looking for does not exist."
  end

  def match_params
    params.require(:match).permit(:tournament_id, :home_team_id, :away_team_id, :start_time, :home_score, :away_score, :status)
  end
end
