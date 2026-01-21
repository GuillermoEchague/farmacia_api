class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :nombre
      t.string :tipo
      t.string :categoria
      t.decimal :precio_compra
      t.decimal :precio_venta
      t.integer :stock_min
      t.integer :stock_max
      t.string :clasificacion_abc
      t.references :supplier, null: false, foreign_key: true

      t.timestamps
    end
  end
end
