class Guild < ApplicationRecord
  extend FriendlyId
  friendly_id :server_id, use: :slugged

  validates :server_id, presence: true, uniqueness: true
end
