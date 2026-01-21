class Auth0Controller < ApplicationController
  def callback
    auth_info = request.env['omniauth.auth']
    @user = User.from_omniauth(auth_info)

    if @user.persisted?
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Welcome, #{@user.name}!"
    else
      redirect_to root_path, alert: 'There was a problem signing in.'
    end
  end

  def failure
    error_message = request.params['message'] || 'Unknown error'
    redirect_to root_path, alert: "Authentication failed: #{error_message}"
  end

  def logout
    reset_session
    redirect_to logout_url, allow_other_host: true
  end

  private

  def logout_url
    request_params = {
      returnTo: root_url,
      client_id: ENV.fetch('AUTH0_CLIENT_ID', nil)
    }

    URI::HTTPS.build(
      host: ENV.fetch('AUTH0_DOMAIN', nil),
      path: '/v2/logout',
      query: request_params.to_query
    ).to_s
  end
end
