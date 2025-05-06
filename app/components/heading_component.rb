# frozen_string_literal: true

class HeadingComponent < ViewComponent::Base
  def initialize(title:, class_name: "")
    @title = title
    @class_name = class_name
  end
end
