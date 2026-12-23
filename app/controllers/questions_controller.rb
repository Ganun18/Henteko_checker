class QuestionsController < ApplicationController
  before_action :set_question

  def show
    @choices            = @question.choices  # Question.find(params[:id]).choices
    @total              = Question.count
    @prev_question      = @question.previous
    @selected_choice_id = answers[@question.id.to_s] # その質問に戻ってきたときだけnilでなくなる。
  end

  def answer
    # この質問の選択肢の中からだけ探す（他の質問の id を送られても無視できる）
    choice = @question.choices.find_by(id: params[:choice_id])
    # ブラウザからのリクエストの本文(URLでない)にchoice_idが入っている
    return redirect_to question_path(@question) unless choice

    answers[@question.id.to_s] = choice.id
    # (session[:answers] ||= {})[@question.id.to_s] = choice.id

    if @question.last?
      finish
    else
      flash[:notice] = "#{choice.reaction}"
      redirect_to question_path(@question.next)
    end
  end

  private

  def set_question
    @question = Question.find(params[:id])
  end

  # { "質問のid" => 選んだChoiceのid } を session に入れておく
  def answers
    session[:answers] ||= {}
  end

  def finish
    # 飛ばした質問があれば、そこへ戻す
    unanswered = Question.ordered.where.not(id: answers.keys).first # まだ答えていない質問の内、最初の1つを取出す answers.keysは回答済みのキーだけ並べる。
    return redirect_to question_path(unanswered) if unanswered

    result = Result.create_from_choice_ids!(answers.values)
    session.delete(:answers)
    flash[:notice] = "#{@question.choices.find_by(id: params[:choice_id]).reaction}"
    redirect_to result_path(result)
  end
end