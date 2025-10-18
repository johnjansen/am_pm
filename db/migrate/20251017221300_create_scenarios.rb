class CreateScenarios < ActiveRecord::Migration[8.1]
  def change
    create_table :scenarios do |t|
      t.string :name
      t.references :feature, null: false, foreign_key: true

      t.timestamps
    end
  end
end
