class WeightEntriesController < ApplicationController
  before_action :authenticate_user!

  def index
    entries = current_user.weight_entries.order(recorded_on: :asc)
    render json: entries
  end

  def show
    entry = current_user.weight_entries.find(params[:id])
    render json: entry
  end

  def create
    weight_entry = current_user.weight_entries.new(weight_entries_params)

    if weight_entry.save
      render json: weight_entry, status: :created
    else
      render_errors(weight_entry)
    end
  end

  def update
    weight_entry = current_user.weight_entries.find(params[:id])

    if weight_entry.update(weight_entries_params)
      render json: weight_entry
    else
      render_errors(weight_entry)
    end
  end

  def destroy
    weight_entry = current_user.weight_entries.find(params[:id])
    weight_entry.destroy

    head :no_content
  end

  private

  def render_errors(resource)
    render json: { errors: resource.errors.full_messages }, status: :unprocessable_entity
  end

  def weight_entries_params
    params.require(:weight_entry).permit(:weight, :notes, :recorded_on)
  end
end
