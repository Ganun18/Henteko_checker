class CreateQuestions < ActiveRecord::Migration[7.2]
  def change
    create_table :questions do |t|
      t.text :body
      t.integer :position
      t.timestamps
    end
    add_index :questions, :position, unique: true
  end
end
