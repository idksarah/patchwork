class PrizePurchase < ApplicationRecord
  belongs_to :user
  belongs_to :prize

  validate :enough_threading
  validate :prize_available

  after_create :apply_changes

  private
  def enough_threading
    errors.add(:base, "you too poor") if user.threading < prize.price
  end

  def prize_available
    errors.add(:base, "prize is out of stock") if prize.remaining <= 0
  end

  def apply_changes
    user.update!(threading: user.threading - prize.price)
    # prize.update!(remaining: (prize.remaining < 0) ? 0 : prize.remaining - 1)
    # stock shouldn't matter bc we'll order after event ends
  end
end
