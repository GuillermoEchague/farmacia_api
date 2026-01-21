# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

puts "🔹 Limpiando la base de datos..."
Alert.destroy_all
DetailSale.destroy_all
Sale.destroy_all
Batch.destroy_all
Product.destroy_all
Supplier.destroy_all
User.destroy_all

puts "🔹 Creando usuarios..."
users = [
  { nombre: "Admin Farma", email: "admin@farma.com", rol: "ADMIN", password: "password", password_confirmation: "password" },
  { nombre: "Farmaceutico 1", email: "farm1@farma.com", rol: "FARMACEUTICO", password: "password", password_confirmation: "password" },
  { nombre: "Tecnico 1", email: "tec1@farma.com", rol: "TECNICO", password: "password", password_confirmation: "password" }
]

users.each { |u| User.create!(u) }

puts "🔹 Creando proveedores..."
suppliers = [
  { nombre: "Lab Salud", contacto: "Carlos Pérez", telefono: "12345678", email: "contacto@labsalud.com" },
  { nombre: "Medicorp", contacto: "Ana Torres", telefono: "87654321", email: "ventas@medicorp.com" }
]

suppliers.each { |s| Supplier.create!(s) }

puts "🔹 Creando productos y lotes..."
products_data = [
  { nombre: "Paracetamol 500mg", tipo: "OTC", categoria: "Analgesico", precio_compra: 50, precio_venta: 100, stock_min: 10, stock_max: 100, clasificacion_abc: "A", supplier: Supplier.first },
  { nombre: "Ibuprofeno 400mg", tipo: "OTC", categoria: "Anti-inflamatorio", precio_compra: 40, precio_venta: 90, stock_min: 5, stock_max: 50, clasificacion_abc: "A", supplier: Supplier.last },
  { nombre: "Vitamina C 1000mg", tipo: "OTC", categoria: "Suplemento", precio_compra: 20, precio_venta: 50, stock_min: 20, stock_max: 200, clasificacion_abc: "B", supplier: Supplier.first },
]

products_data.each do |p|
  product = Product.create!(p)
  # Crear lotes
  2.times do |i|
    Batch.create!(
      product: product,
      lote: "L#{i+1}-#{product.nombre[0..2].upcase}",
      fecha_caducidad: Date.today + ((i+1)*180),
      cantidad: rand(product.stock_min..product.stock_max)
    )
  end
end

puts "🔹 Creando ventas simuladas..."
sale1 = Sale.create!(user: User.find_by(rol: "FARMACEUTICO"), total: 0, estado: "COMPLETADA")
product = Product.first
batch = product.batches.first
DetailSale.create!(sale: sale1, product: product, batch: batch, cantidad: 5, precio_unitario: product.precio_venta)
batch.update!(cantidad: batch.cantidad - 5)
sale1.update!(total: 5 * product.precio_venta)

puts "🔹 Creando alertas por stock bajo o caducidad..."
Product.all.each do |p|
  p.batches.each do |b|
    # Stock bajo
    if b.cantidad <= p.stock_min
      Alert.create!(mensaje: "Stock bajo para #{p.nombre}", tipo: "STOCK", estado: "PENDIENTE", product: p)
    end
    # Caducidad próxima (< 90 días)
    if b.fecha_caducidad <= Date.today + 90
      Alert.create!(mensaje: "Producto #{p.nombre} próximo a caducar", tipo: "CADUCIDAD", estado: "PENDIENTE", product: p)
    end
  end
end

puts "✅ Seeds completados!"
