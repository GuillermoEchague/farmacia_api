class CreateDetailSales < ActiveRecord::Migration[8.1]
  def change
    create_table :detail_sales do |t|
      t.references :sale, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.references :batch, null: false, foreign_key: true
      t.integer :cantidad
      t.decimal :precio_unitario

      t.timestamps
    end
  end
end
