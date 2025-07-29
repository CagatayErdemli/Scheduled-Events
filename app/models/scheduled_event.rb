# app/models/scheduled_event.rb
class ScheduledEvent < ApplicationRecord
  belongs_to :google_account
  belongs_to :user

  validates :title, presence: true
  validates :scheduled_at, presence: true
end
