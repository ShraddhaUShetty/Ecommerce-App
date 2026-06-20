class ApplicationController < ActionController::Base
  def admin?
    current_user && current_user.role == "admin"
  end
end