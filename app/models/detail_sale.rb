class DetailSale < ApplicationRecord
  belongs_to :sale
  belongs_to :product
  belongs_to :batch
end
