
class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description
      t.datetime :due_date
      t.string :priority
      t.string :status, null: false, default: "new"
      t.datetime :completed_at
      t.references :project, null: false, foreign_key: true
      t.references :assignee, foreign_key: { to_table: :users } # Nullable

      t.timestamps
    end
  end
end
