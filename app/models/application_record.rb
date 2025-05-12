class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  def next_item
    self.class.where("id > ?", id).first || self.class.where("id = 1").first
  end

  def prev_item
    self.class.where("id < ?", id).last || self.class.last
  end
end
