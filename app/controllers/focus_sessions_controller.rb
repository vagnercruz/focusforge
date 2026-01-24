class FocusSessionsController < ApplicationController
  before_action :authenticate_user!

  def new
    @session = FocusSession.new
  end

  def create
    @session = current_user.focus_sessions.create!(
      subject: params[:focus_session][:subject],
      mode: params[:focus_session][:mode],
      start_time: Time.current
    )
    redirect_to @session
  end

  def show
    @session = current_user.focus_sessions.find(params[:id])
  end

  def update
    @session = current_user.focus_sessions.find(params[:id])
    @session.update!(
      end_time: Time.current,
      total_seconds: params[:total_seconds]
    )
    redirect_to root_path
  end
end
