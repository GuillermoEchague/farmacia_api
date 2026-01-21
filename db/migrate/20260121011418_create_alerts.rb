class CreateAlerts < ActiveRecord::Migration[8.1]
  def change
    create_table :alerts do |t|
      t.string :mensaje
      t.string :tipo
      t.string :estado
      t.references :product, null: false, foreign_key: true

      t.timestamps
    end
  end
end
