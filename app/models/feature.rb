class Feature < ApplicationRecord
  belongs_to :project
  has_rich_text :description
  has_many :scenarios, dependent: :destroy
end
