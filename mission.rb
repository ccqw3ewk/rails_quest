class Mission < ApplicationRecord
  enum :status, { active: "active", completed: "completed", failed: "failed" }

  belongs_to :agent

  validates :title, presence: true
  validates :status, presence: true
end