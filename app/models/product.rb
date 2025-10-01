class Product < ApplicationRecord
  validates :title, :price, :stock_quantity, presence: true
  validates :price, numericality: true
  validates :stock_quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
