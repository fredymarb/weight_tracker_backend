class WeightEntriesController < ApplicationController
  before_action :authenticate_user!

  def index
    render json: current_user.weight_entries.order(recorded_on: :asc)
  end
end
