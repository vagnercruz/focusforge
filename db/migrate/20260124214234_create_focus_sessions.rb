class CreateFocusSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :focus_sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :subject
      t.integer :mode
      t.datetime :start_time
      t.datetime :end_time
      t.integer :total_seconds
      t.integer :cycles_completed

      t.timestamps
    end
  end
end
