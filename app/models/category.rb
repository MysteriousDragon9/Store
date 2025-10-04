class Category < ApplicationRecord
has_many :products, dependent: :destroy
  validates :name, presence: true
end

# app/models/product.rb
class Product < ApplicationRecord
  belongs_to :category
  validates :title, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
