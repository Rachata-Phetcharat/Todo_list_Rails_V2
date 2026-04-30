class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_user

  before_action :authenticate_user!, unless: :public_page?

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

  def current_user
    info = session[:user_info]
    info.present? ? info.with_indifferent_access : nil
  end

  def authenticate_user!
    unless current_user
      redirect_to "/login", alert: "กรุณาเข้าสู่ระบบก่อน"
    end
  end

  def public_page?
    controller_name == "login"
  end
end
