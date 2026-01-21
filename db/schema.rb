# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_21_011418) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "alerts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "estado"
    t.string "mensaje"
    t.bigint "product_id", null: false
    t.string "tipo"
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_alerts_on_product_id"
  end

  create_table "batches", force: :cascade do |t|
    t.integer "cantidad"
    t.datetime "created_at", null: false
    t.date "fecha_caducidad"
    t.string "lote"
    t.bigint "product_id", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_batches_on_product_id"
  end

  create_table "detail_sales", force: :cascade do |t|
    t.bigint "batch_id", null: false
    t.integer "cantidad"
    t.datetime "created_at", null: false
    t.decimal "precio_unitario"
    t.bigint "product_id", null: false
    t.bigint "sale_id", null: false
    t.datetime "updated_at", null: false
    t.index ["batch_id"], name: "index_detail_sales_on_batch_id"
    t.index ["product_id"], name: "index_detail_sales_on_product_id"
    t.index ["sale_id"], name: "index_detail_sales_on_sale_id"
  end

  create_table "inventories", force: :cascade do |t|
    t.integer "cantidad"
    t.datetime "created_at", null: false
    t.bigint "product_id", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_inventories_on_product_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "categoria"
    t.string "clasificacion_abc"
    t.datetime "created_at", null: false
    t.string "nombre"
    t.decimal "precio_compra"
    t.decimal "precio_venta"
    t.integer "stock_max"
    t.integer "stock_min"
    t.bigint "supplier_id", null: false
    t.string "tipo"
    t.datetime "updated_at", null: false
    t.index ["supplier_id"], name: "index_products_on_supplier_id"
  end

  create_table "sales", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "estado"
    t.decimal "total"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sales_on_user_id"
  end

  create_table "suppliers", force: :cascade do |t|
    t.string "contacto"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "nombre"
    t.string "telefono"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "nombre"
    t.string "password_digest"
    t.string "rol"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "alerts", "products"
  add_foreign_key "batches", "products"
  add_foreign_key "detail_sales", "batches"
  add_foreign_key "detail_sales", "products"
  add_foreign_key "detail_sales", "sales"
  add_foreign_key "inventories", "products"
  add_foreign_key "products", "suppliers"
  add_foreign_key "sales", "users"
end
