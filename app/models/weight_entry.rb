class WeightEntry < ApplicationRecord
  belongs_to :user

  validates :weight, presence: true
  validates :recorded_on, presence: true
end
