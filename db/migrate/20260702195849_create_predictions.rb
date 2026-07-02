class CreatePredictions < ActiveRecord::Migration[8.1]
  def change
    create_table :predictions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :match, null: false, foreign_key: true
      t.integer :predicted_home_score
      t.integer :predicted_away_score

      t.timestamps
    end
  end
end
