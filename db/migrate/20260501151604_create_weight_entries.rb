class CreateWeightEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :weight_entries do |t|
      t.decimal :weight
      t.date :recorded_on
      t.text :notes
      t.references :user, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
