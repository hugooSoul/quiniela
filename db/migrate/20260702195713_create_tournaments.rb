class CreateTournaments < ActiveRecord::Migration[8.1]
  def change
    create_table :tournaments do |t|
      t.string :name
      t.integer :year
      t.integer :status

      t.timestamps
    end
  end
end
