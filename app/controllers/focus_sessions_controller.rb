class FocusSessionsController < ApplicationController
  before_action :authenticate_user!

  # GET /focus_sessions/new
  def new
    # Associa a sessão ao usuário logado já no new
    @session = current_user.focus_sessions.build(mode: :free)
  end

  # POST /focus_sessions
  def create
    @session = current_user.focus_sessions.build(focus_session_params)
    @session.start_time = Time.current

    if @session.save
      redirect_to @session, notice: "Focus session criada com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /focus_sessions/:id
  def show
    @session = current_user.focus_sessions.find(params[:id])
  end

  # PATCH/PUT /focus_sessions/:id
  def update
    @session = current_user.focus_sessions.find(params[:id])
    if @session.update(update_session_params)
      redirect_to root_path, notice: "Sessão atualizada!"
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

  # Strong parameters para criação
  def focus_session_params
    params.require(:focus_session).permit(:subject, :mode)
  end

  # Strong parameters para update (ex: finalizar sessão)
  def update_session_params
    params.require(:focus_session).permit(:end_time, :total_seconds)
  end
end
