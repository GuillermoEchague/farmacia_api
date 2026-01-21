class Product < ApplicationRecord
  belongs_to :supplier
  has_many :batches

  def total_stock
    batches.where("fecha_caducidad >= ?", Date.today).sum(:cantidad)
  end
end
