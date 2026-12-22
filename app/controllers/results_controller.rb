class ResultsController < ApplicationController
  def show
    @result = Result.includes(:rank).find_by!(token: params[:token])
    @rank = @result.rank
  end
end
