class LoginController < ApplicationController
  skip_before_action :authenticate_user!

  def index
    if current_user
      redirect_to todos_path
    end
  end
end
