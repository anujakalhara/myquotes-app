class Quote < ApplicationRecord
  belongs_to :user
  belongs_to :philosopher, optional:true
  has_many :quote_categories, dependent: :destroy
  has_many :categories, through: :quote_categories

  #allow thorugh nested form
  accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true 
  accepts_nested_attributes_for :philosopher

  validates :quote_text, presence: true #validate quote text is avaible
end
 