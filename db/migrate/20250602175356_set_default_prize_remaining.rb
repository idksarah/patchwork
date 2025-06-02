class SetDefaultPrizeRemaining < ActiveRecord::Migration[8.0]
  def change
    change_column_default :prizes, :remaining, from: nil, to: 0
  end
end
