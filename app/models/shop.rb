class Shop < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  belongs_to :user
  has_one_attached :logo
  has_many :products, dependent: :destroy
  has_many :wishlists, dependent: :destroy

  validates :name, presence: true
  validates :slug, uniqueness: { scope: :user_id }

  scope :active, -> { where(active: true) }

  def to_param
    slug
  end
end
