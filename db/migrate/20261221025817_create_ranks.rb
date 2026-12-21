class CreateRanks < ActiveRecord::Migration[7.2]
  def change
    create_table :ranks do |t|
      t.string :name
      t.string :character_name
      t.integer :min_score
      t.integer :max_score
      t.text :description
      t.string :image
      t.timestamps
    end
  end
end
