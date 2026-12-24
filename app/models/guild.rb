class Guild < ApplicationRecord
  validates :serverId, presence: true, uniqueness: true
end
