class Result < ApplicationRecord
  belongs_to :rank
  has_secure_token :token

  validates :total_score, presence: true,
  numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  
  # URLにidではなくtokenを使う(/result/aB3xL9...) デフォルトではto_paramはidを返す
  def to_param
    token
  end

  # 選ばれたchoiceのidの配列から、合計点とランクを決めて保存する
  def self.create_from_choice_ids!(choice_ids)
    total = Choice.where(id: choice_ids).sum(:score)
    create!(total_score: total, rank: Rank.for_score(total)) 
    # 自動でRankテーブルのidをResultテーブルのrank_idに変換し保存する
  end
end
