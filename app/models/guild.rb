class Guild < ApplicationRecord
  extend FriendlyId
  friendly_id :server_id, use: :slugged

  has_many :accepted_emails, dependent: :destroy

  validates :server_id, presence: true, uniqueness: true
end
