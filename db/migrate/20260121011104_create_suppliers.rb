class CreateSuppliers < ActiveRecord::Migration[8.1]
  def change
    create_table :suppliers do |t|
      t.string :nombre
      t.string :contacto
      t.string :telefono
      t.string :email

      t.timestamps
    end
  end
end
