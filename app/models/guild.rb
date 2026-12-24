class Guild < ApplicationRecord
  extend FriendlyId
  friendly_id :serverId, use: :slugged

  validates :serverId, presence: true, uniqueness: true
end
