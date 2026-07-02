class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.references :tournament, null: false, foreign_key: true
      t.integer :home_team_id
      t.integer :away_team_id
      t.datetime :start_time
      t.integer :home_score
      t.integer :away_score
      t.integer :status

      t.timestamps
    end
    add_index :matches, :home_team_id
    add_index :matches, :away_team_id
  end
end
