# frozen_string_literal: true

class SignComponent < ViewComponent::Base
  renders_one :children
  def initialize(class_name: "")
    @class_name = class_name
  end
end
