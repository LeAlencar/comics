class Product < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  has_many :wishlists, dependent: :destroy
  belongs_to :shop

  enum :status, { available: 0, pre_order: 1, sold_out: 2 }

  validates :title, :price, presence: true
  validates :price, numericality: { greater_than: 0 }
  validates :cover_image, presence: true
  validates :slug, uniqueness: { scope: :shop_id }  # ← SCOPED!

  scope :recent, -> { order(created_at: :desc) }
  scope :available, -> { where(status: :available) }
  scope :by_shop, ->(shop) { where(shop: shop) }
  has_one_attached :cover_image

  def to_param
    slug
  end

  def recently_added?
    created_at > 7.days.ago
  end
end
