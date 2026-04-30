class SessionsController < ApplicationController
  skip_before_action :authenticate_user!

  def create
    auth = request.env["omniauth.auth"]
    # puts auth.to_hash
    session[:id_token] = auth.dig("extra", "id_token")

    if auth.nil? || auth.info.nil?
      redirect_to login_path, alert: "Authentication failed. Please try again."
      return
    end

    # Store user information in the session
    session[:user_info] = {
      uid:      auth.uid,
      provider: auth.provider,
      name:     auth.info.name,
      email:    auth.info.email
    }

    redirect_to todos_path, notice: "Signed in as #{session[:user_info][:name]}"
  end

  def destroy
    id_hint = session[:id_token]

    reset_session

    logout_url = "#{keycloak_base_url}/realms/#{keycloak_realm}/protocol/openid-connect/logout"

    query_params = {
      id_token_hint: id_hint,
      post_logout_redirect_uri: root_url
  }

    redirect_to "#{logout_url}?#{query_params.to_query}", allow_other_host: true, notice: "Signed out!"
  end

  private

  def keycloak_base_url
    host = Rails.application.credentials.dig(:keycloak, :host) || ENV["KEYCLOAK_HOST"] || "http://localhost"
    port = Rails.application.credentials.dig(:keycloak, :port) || ENV["KEYCLOAK_PORT"] || 8080
    "#{host}:#{port}"
  end

  def keycloak_realm
    Rails.application.credentials.dig(:keycloak, :realm) || ENV["KEYCLOAK_REALM"] || "master"
  end
end
