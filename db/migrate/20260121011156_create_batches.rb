class CreateBatches < ActiveRecord::Migration[8.1]
  def change
    create_table :batches do |t|
      t.references :product, null: false, foreign_key: true
      t.string :lote
      t.date :fecha_caducidad
      t.integer :cantidad

      t.timestamps
    end
  end
end
