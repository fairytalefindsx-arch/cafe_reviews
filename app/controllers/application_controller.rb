class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  # Reviews are personal notes, not public content - require a login everywhere
  # except in development/test so local work isn't interrupted. Credentials
  # come from BASIC_AUTH_USER / BASIC_AUTH_PASSWORD (set as Fly secrets in
  # production); there is no insecure default, so misconfiguration fails
  # closed instead of leaving the app open.
  before_action :authenticate, unless: -> { Rails.env.local? }

  private

  def authenticate
    authenticate_or_request_with_http_basic("Café Reviewer") do |username, password|
      ActiveSupport::SecurityUtils.secure_compare(username, ENV.fetch("BASIC_AUTH_USER")) &
        ActiveSupport::SecurityUtils.secure_compare(password, ENV.fetch("BASIC_AUTH_PASSWORD"))
    end
  end
end
