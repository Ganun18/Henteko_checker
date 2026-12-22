class Rank < ApplicationRecord
  has_many :results, dependent: :restrict_with_error

  validates :name, :character_name, :min_score, :max_score, presence: true

  # 点数が min_score〜max_score に入るランクを返す
  def self.for_score(score)
    where("min_score <= ? AND max_score >= ?", score, score).first
  end

  # 点数の低い順で何番目のランクか(例:08)
  def number
    format("%02d", Rank.where("min_score <= ?", min_score).count)
  end
end
