class AuthCallbacksController < ApplicationController
  def spotify
    auth = request.env["omniauth.auth"]
    current_user.update!(
      spotify_token: auth.credentials.token,
      spotify_refresh_token: auth.credentials.refresh_token
    )
    redirect_to settings_path
  end
end
