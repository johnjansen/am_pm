class Project < ApplicationRecord
  has_rich_text :description
  has_many :features, dependent: :destroy
end
