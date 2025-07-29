class CreateScheduledEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :scheduled_events do |t|
      t.string :title
      t.text :description
      t.datetime :scheduled_at
      t.references :google_account, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
