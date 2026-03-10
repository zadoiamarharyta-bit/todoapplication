
class Task < ApplicationRecord
  validates :title, presence: true
  
  # Ensure new tasks aren't finished by default
  after_initialize :set_defaults, if: :new_record?

  def set_defaults
    self.completed ||= false
  end
end
