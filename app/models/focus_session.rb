class FocusSession < ApplicationRecord
  belongs_to :user

  enum mode: {free: 0, pomodoro: 1}

  validates :subject, presence: true
  validates :mode, presence: true
end
