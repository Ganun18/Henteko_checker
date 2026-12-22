class CreateResults < ActiveRecord::Migration[8.1]
  def change
    create_table :results do |t|
      t.string :token, null: false  # シェアURL用のランダムな文字列
      t.integer :total_score, null: false
      t.references :rank, null: false, foreign_key: true

      t.timestamps
    end
    add_index :results, :token, unique: true
  end
end
