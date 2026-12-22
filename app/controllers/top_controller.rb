class TopController < ApplicationController
  def index
    @first_question = Question.ordered.first
  end
end
