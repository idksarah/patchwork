# frozen_string_literal: true

class QaComponent < ViewComponent::Base
  def initialize(question: "", answer: "")
    @question = question
    @answer = answer
  end
end
