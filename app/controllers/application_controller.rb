class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  helper_method :current_user, :user_signed_in?

  private

  def current_user
    Current.user
  end

  def user_signed_in?
    Current.user.present?
  end

  def require_user
    redirect_to login_path, alert: "Sign in required" unless user_signed_in?
  end

  def require_shop_owner
    redirect_to root_path, alert: "Not authorized" unless current_user&.shops&.exists?
  end
end
