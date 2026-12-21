class Choice < ApplicationRecord
  belongs_to :question

  validates :body, presence: true
  validates :score, presence: true, numericality: { only_integer: true }
  validates :position, presence: true, uniqueness: { scope: :question_id }
end
