class Photo < ApplicationRecord
  validate :always_fail, on: :demo_failure

  private

  def always_fail
    errors.add(:base, "This is a simulated failure")
  end
end
